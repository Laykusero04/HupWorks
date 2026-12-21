import 'dart:io';
import 'package:freelancer/core/auth/role_cache.dart';
import 'package:freelancer/core/utils/app_logger.dart';
import 'package:freelancer/data/models/seller_skill_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileService {
  static final _client = Supabase.instance.client;

  /// In-memory copy of the last [getProfile] result for the signed-in user.
  ///
  /// [Scaffold.drawer] disposes its child while closed on mobile, so the drawer
  /// profile widget is recreated on each open; caching avoids a blank skeleton
  /// and duplicate network calls.
  static Map<String, dynamic>? _profileCache;
  static String? _cacheUserId;

  static void clearProfileCache() {
    _profileCache = null;
    _cacheUserId = null;
  }

  /// Synchronous read of cached profile for the current session (same user id).
  static Map<String, dynamic>? peekCachedProfile() {
    final user = _client.auth.currentUser;
    if (user == null || _cacheUserId != user.id || _profileCache == null) {
      return null;
    }
    return Map<String, dynamic>.from(_profileCache!);
  }

  static double? parseRatingValue(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value.trim());
    return null;
  }

  static int ratingAsStars(dynamic value) {
    final v = parseRatingValue(value);
    if (v == null) return 0;
    return v.round().clamp(0, 5);
  }

  static double? latitudeFromProfile(Map<String, dynamic> profile) {
    final v = profile['latitude'];
    if (v is num) return v.toDouble();
    if (v is String) return double.tryParse(v.trim());
    return null;
  }

  static double? longitudeFromProfile(Map<String, dynamic> profile) {
    final v = profile['longitude'];
    if (v is num) return v.toDouble();
    if (v is String) return double.tryParse(v.trim());
    return null;
  }

  static bool hasProfileCoordinates(Map<String, dynamic> profile) {
    return latitudeFromProfile(profile) != null &&
        longitudeFromProfile(profile) != null;
  }

  /// Average rating from review rows (e.g. [getReviewsReceived]).
  static double averageFromReviewRows(List<Map<String, dynamic>> reviews) {
    if (reviews.isEmpty) return 0;
    var sum = 0.0;
    var n = 0;
    for (final r in reviews) {
      final v = parseRatingValue(r['rating']);
      if (v != null) {
        sum += v;
        n++;
      }
    }
    if (n == 0) return 0;
    return double.parse((sum / n).toStringAsFixed(1));
  }

  /// Prefer live [reviews] when profile summary is missing or zero.
  static ({double rating, int count}) resolveReviewDisplay({
    required Map<String, dynamic>? profile,
    required List<Map<String, dynamic>> reviews,
  }) {
    var count = (profile?['review_count'] as num?)?.toInt() ?? 0;
    var rating = parseRatingValue(profile?['rating']) ?? 0;

    if (reviews.isNotEmpty) {
      final fromRows = averageFromReviewRows(reviews);
      if (count <= 0) count = reviews.length;
      if (rating <= 0 && fromRows > 0) rating = fromRows;
    }

    return (rating: rating, count: count);
  }

  /// Batch-merge live review averages into profile maps (Talent / Top Freelancers).
  static Future<List<Map<String, dynamic>>> enrichProfilesWithReviewStats(
    List<Map<String, dynamic>> profiles,
  ) async {
    if (profiles.isEmpty) return profiles;

    final ids = profiles
        .map((p) => p['id']?.toString())
        .whereType<String>()
        .where((id) => id.isNotEmpty)
        .toList();
    if (ids.isEmpty) return profiles;

    final rows = await _client
        .from('reviews')
        .select('reviewed_id, rating')
        .inFilter('reviewed_id', ids);

    final stats = <String, ({double sum, int count})>{};
    for (final raw in rows as List<dynamic>) {
      final r = Map<String, dynamic>.from(raw as Map);
      final id = r['reviewed_id']?.toString();
      final v = parseRatingValue(r['rating']);
      if (id == null || v == null) continue;
      final prev = stats[id];
      stats[id] = prev == null
          ? (sum: v, count: 1)
          : (sum: prev.sum + v, count: prev.count + 1);
    }

    final enriched = profiles.map((p) {
      final copy = Map<String, dynamic>.from(p);
      final id = p['id']?.toString();
      final s = id != null ? stats[id] : null;
      if (s != null && s.count > 0) {
        copy['rating'] = double.parse((s.sum / s.count).toStringAsFixed(1));
        copy['review_count'] = s.count;
      }
      return copy;
    }).toList();

    enriched.sort((a, b) {
      final ra = parseRatingValue(a['rating']) ?? 0;
      final rb = parseRatingValue(b['rating']) ?? 0;
      return rb.compareTo(ra);
    });

    return enriched;
  }

  /// Refreshes the in-memory profile cache with live review stats.
  ///
  /// The stored `profiles.rating` is calculated by the database from `reviews`
  /// (migration 0053) and cannot be written from the app, so this method never
  /// writes to the server (T-0121). Name kept for existing callers.
  static Future<void> syncReviewStatsToProfile(String profileId) async {
    final stats = await _reviewStatsForProfile(profileId);
    final rating = stats.count > 0
        ? double.parse((stats.sum / stats.count).toStringAsFixed(1))
        : 0.0;

    final user = _client.auth.currentUser;
    if (user != null && user.id == profileId && _profileCache != null) {
      _profileCache!['rating'] = rating;
      _profileCache!['review_count'] = stats.count;
    }
  }

  /// Loads `rating` values where this user is the person being reviewed.
  static Future<({double sum, int count})> _reviewStatsForProfile(
      String profileId) async {
    final rows = await _client
        .from('reviews')
        .select('rating')
        .eq('reviewed_id', profileId);
    final list = (rows as List<dynamic>)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
    if (list.isEmpty) return (sum: 0.0, count: 0);
    var sum = 0.0;
    var n = 0;
    for (final r in list) {
      final v = parseRatingValue(r['rating']);
      if (v != null) {
        sum += v;
        n++;
      }
    }
    if (n == 0) return (sum: 0.0, count: list.length);
    return (sum: sum, count: n);
  }

  /// Fetch current user's profile.
  ///
  /// Merges live [reviews] stats: when there is at least one review, `rating` is
  /// the average (1 decimal); otherwise the `profiles.rating` column is kept.
  /// Adds `review_count` (may be 0).
  ///
  /// When [forceRefresh] is false and a cache exists for the current user,
  /// returns the cache without hitting the network.
  static Future<Map<String, dynamic>?> getProfile(
      {bool forceRefresh = false}) async {
    final user = _client.auth.currentUser;
    if (user == null) return null;

    final Map<String, dynamic> profile;
    if (!forceRefresh && _cacheUserId == user.id && _profileCache != null) {
      profile = Map<String, dynamic>.from(_profileCache!);
    } else {
      // Own row through the owner-only view (FIX B, R1): the base table no
      // longer exposes private columns to API roles after migration 0055.
      final data =
          await _client.from('my_profile').select().eq('id', user.id).single();
      profile = Map<String, dynamic>.from(data);
    }

    final stats = await _reviewStatsForProfile(user.id);
    profile['review_count'] = stats.count;
    if (stats.count > 0) {
      final avg = stats.sum / stats.count;
      profile['rating'] = double.parse(avg.toStringAsFixed(1));
    } else {
      profile['rating'] = parseRatingValue(profile['rating']) ?? 0.0;
    }

    _profileCache = Map<String, dynamic>.from(profile);
    _cacheUserId = user.id;
    final role = profile['role'];
    if (role is String && role.trim().isNotEmpty) {
      // Must pass onboarding flag — omitting it used to reset sellers to
      // "needs setup" and GoRouter would send My Profile back to setup.
      final completed = profile['seller_onboarding_completed'];
      RoleCache.set(
        userId: user.id,
        role: role,
        sellerOnboardingCompleted: completed is bool
            ? completed
            : (role.trim().toLowerCase() != 'seller'),
      );
    }
    return Map<String, dynamic>.from(profile);
  }

  /// Live review stats for any profile (client or seller).
  static Future<({double rating, int reviewCount})> getReviewStats(
    String profileId,
  ) async {
    final stats = await _reviewStatsForProfile(profileId);
    if (stats.count <= 0) {
      return (rating: 0.0, reviewCount: 0);
    }
    return (
      rating: double.parse((stats.sum / stats.count).toStringAsFixed(1)),
      reviewCount: stats.count,
    );
  }

  /// Public client profile for sellers (find jobs, job details).
  static Future<Map<String, dynamic>?> getPublicClientProfile(
    String clientId,
  ) async {
    final data = await _client
        .from('profiles')
        .select(
          'id, role, name, country, city, gender, '
          'profile_image_url, bio, rating, created_at, '
          'verification_status, profile_photo_status, '
          'company_name, company_website',
        )
        .eq('id', clientId)
        .eq('role', 'client')
        .maybeSingle();
    if (data == null) return null;

    final profile = Map<String, dynamic>.from(data);
    final reviewStats = await getReviewStats(clientId);
    profile['review_count'] = reviewStats.reviewCount;
    profile['rating'] = reviewStats.reviewCount > 0
        ? reviewStats.rating
        : (parseRatingValue(profile['rating']) ?? 0.0);

    final jobs =
        await _client.from('job_posts').select('id').eq('client_id', clientId);
    profile['job_posts_count'] = (jobs as List).length;

    return profile;
  }

  /// Public seller profile for clients (Talent browse, service details).
  ///
  /// Applicants whose `profiles.role` is still `client` are included so an
  /// employer can open the photo and name from a job application.
  static Future<Map<String, dynamic>?> getPublicSellerProfile(
      String sellerId) async {
    // Public columns only (FIX B): no date of birth, street address or
    // rejection reasons. Age comes from the `seller_public_age` view and is
    // only non-null when the freelancer turned "show my age" on.
    const columns =
        'id, name, profile_image_url, bio, rating, created_at, country, city, '
        'verification_status, profile_photo_status, '
        'seller_profiles(job_title, about, skills, languages, education, experience, show_age)';
    final seller = await _client
        .from('profiles')
        .select(columns)
        .eq('id', sellerId)
        .eq('role', 'seller')
        .maybeSingle();
    final data = seller ??
        await _client
            .from('profiles')
            .select(columns)
            .eq('id', sellerId)
            .maybeSingle();
    if (data == null) return null;

    final profile = Map<String, dynamic>.from(data);
    profile['age_years'] = await _publicAgeYears(sellerId);
    final stats = await _reviewStatsForProfile(sellerId);
    profile['review_count'] = stats.count;
    if (stats.count > 0) {
      profile['rating'] =
          double.parse((stats.sum / stats.count).toStringAsFixed(1));
    } else {
      profile['rating'] = parseRatingValue(profile['rating']) ?? 0.0;
    }
    return profile;
  }

  /// Whole-year age from the `seller_public_age` view; null unless the
  /// freelancer opted in (or the view is not available yet).
  static Future<int?> _publicAgeYears(String sellerId) async {
    try {
      final row = await _client
          .from('seller_public_age')
          .select('age_years')
          .eq('user_id', sellerId)
          .maybeSingle();
      final v = row?['age_years'];
      return v is num ? v.toInt() : null;
    } catch (e, st) {
      AppLogger.error('ProfileService.publicAgeYears', e, st);
      return null;
    }
  }

  /// Public location line for another user's profile: "city, country".
  /// Never a street address.
  static String? publicLocationFromProfile(Map<String, dynamic> profile) {
    final parts = [profile['city'], profile['country']]
        .map((v) => v is String ? v.trim() : '')
        .where((s) => s.isNotEmpty)
        .toList();
    return parts.isEmpty ? null : parts.join(', ');
  }

  /// Age to show on a PUBLIC seller profile: only the server-provided
  /// `age_years` (consent-gated). Never derived from a date of birth.
  static int? publicAgeFromProfile(Map<String, dynamic> profile) {
    final v = profile['age_years'];
    return v is num ? v.toInt() : null;
  }

  static Map<String, dynamic>? _sellerProfileRow(Map<String, dynamic> profile) {
    final sp = profile['seller_profiles'];
    if (sp is Map<String, dynamic>) return sp;
    if (sp is List && sp.isNotEmpty && sp.first is Map<String, dynamic>) {
      return sp.first as Map<String, dynamic>;
    }
    return null;
  }

  static Map<String, dynamic>? sellerPrivateDetailsFromProfile(
      Map<String, dynamic> profile) {
    return _privateDetailsRow(profile);
  }

  static Map<String, dynamic>? _privateDetailsRow(
      Map<String, dynamic> profile) {
    final pd = profile['seller_private_details'];
    if (pd is Map<String, dynamic>) return pd;
    if (pd is List && pd.isNotEmpty && pd.first is Map<String, dynamic>) {
      return pd.first as Map<String, dynamic>;
    }
    return null;
  }

  /// Full seller profile for edit screen (includes private details).
  static Future<Map<String, dynamic>?> getSellerProfileForEdit() async {
    final user = _client.auth.currentUser;
    if (user == null) return null;

    // Own rows only: my_profile / my_seller_profile are owner-only views and
    // seller_private_details has an own-row RLS policy.
    final profileRow = await _client
        .from('my_profile')
        .select()
        .eq('id', user.id)
        .eq('role', 'seller')
        .maybeSingle();
    if (profileRow == null) return null;

    final sellerRow = await _client
        .from('my_seller_profile')
        .select()
        .eq('user_id', user.id)
        .maybeSingle();
    final privateRow = await _client
        .from('seller_private_details')
        .select('date_of_birth, street_address, state, postal_code')
        .eq('user_id', user.id)
        .maybeSingle();

    return {
      ...Map<String, dynamic>.from(profileRow),
      'seller_profiles':
          sellerRow == null ? null : Map<String, dynamic>.from(sellerRow),
      'seller_private_details':
          privateRow == null ? null : Map<String, dynamic>.from(privateRow),
    };
  }

  /// The signed-in freelancer's OLD date of birth (owner-only old table), used
  /// only as a read-only prefill. Null when none, not a seller, or on error.
  static Future<DateTime?> getOwnOldSellerDateOfBirth() async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) return null;
      final row = await _client
          .from('seller_private_details')
          .select('date_of_birth')
          .eq('user_id', user.id)
          .maybeSingle();
      return parseDateOfBirth(row?['date_of_birth']);
    } catch (_) {
      return null;
    }
  }

  /// Persist seller extended + private profile fields.
  ///
  /// Date of birth and street address are written ONLY to the owner-only
  /// `seller_private_details` table (FIX B). They are no longer copied to the
  /// public `seller_profiles` row. [address] is the legacy single-field form
  /// value and is stored as the private street address when [streetAddress]
  /// is not given. [showAge] is the age-consent switch (off by default).
  static Future<void> updateSellerProfile({
    required String? jobTitle,
    required String? about,
    required List<SellerSkill> skills,
    DateTime? dateOfBirth,
    String? address,
    List<String>? languages,
    String? streetAddress,
    String? state,
    String? postalCode,
    bool? showAge,
    bool clearPublicCountryCity = true,

    /// False on the Edit profile screen: the private date of birth and address
    /// now live in the new owner-only private-details table, so this old table is left untouched
    /// (a null date here would otherwise wipe the old value).
    bool updatePrivateDetails = true,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('Not logged in');

    final sellerUpdates = <String, dynamic>{
      'job_title': jobTitle?.trim().isEmpty == true ? null : jobTitle?.trim(),
      'about': about?.trim().isEmpty == true ? null : about?.trim(),
      'skills': skills.map((s) => s.toJson()).toList(),
      if (showAge != null) 'show_age': showAge,
    };
    if (languages != null) {
      sellerUpdates['languages'] =
          languages.map((l) => l.trim()).where((l) => l.isNotEmpty).toList();
    }

    await _client
        .from('seller_profiles')
        .update(sellerUpdates)
        .eq('user_id', user.id);

    if (updatePrivateDetails) {
      final street = streetAddress ?? address;
      await _client.from('seller_private_details').upsert({
        'user_id': user.id,
        // Only sent when given: an upsert without the column leaves an existing
        // old date untouched (a null here used to erase it, T-0228).
        if (dateOfBirth != null)
          'date_of_birth': '${dateOfBirth.year.toString().padLeft(4, '0')}-'
              '${dateOfBirth.month.toString().padLeft(2, '0')}-'
              '${dateOfBirth.day.toString().padLeft(2, '0')}',
        if (street != null)
          'street_address': street.trim().isEmpty ? null : street.trim(),
        if (state != null) 'state': state.trim().isEmpty ? null : state.trim(),
        if (postalCode != null)
          'postal_code': postalCode.trim().isEmpty ? null : postalCode.trim(),
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
    }

    if (clearPublicCountryCity) {
      await _client.from('profiles').update({
        'country': null,
        'city': null,
      }).eq('id', user.id);

      if (_profileCache != null && _cacheUserId == user.id) {
        _profileCache!['country'] = null;
        _profileCache!['city'] = null;
      }
    }
  }

  static String? sellerJobTitleFromProfile(Map<String, dynamic> profile) {
    final row = _sellerProfileRow(profile);
    final title = row?['job_title'] as String?;
    return title?.trim().isEmpty == true ? null : title?.trim();
  }

  static String? sellerAboutFromProfile(Map<String, dynamic> profile) {
    final row = _sellerProfileRow(profile);
    final a = row?['about'] as String?;
    return a?.trim().isEmpty == true ? null : a?.trim();
  }

  static List<SellerSkill> sellerSkillsFromProfile(
      Map<String, dynamic> profile) {
    final row = _sellerProfileRow(profile);
    if (row == null) return const [];
    final skills = row['skills'];
    if (skills is! List) return const [];

    final result = <SellerSkill>[];
    for (final item in skills) {
      if (item is Map<String, dynamic>) {
        final skill = SellerSkill.fromJson(item);
        if (skill.name.isNotEmpty) result.add(skill);
      } else if (item is Map) {
        final skill = SellerSkill.fromJson(Map<String, dynamic>.from(item));
        if (skill.name.isNotEmpty) result.add(skill);
      } else if (item is String && item.trim().isNotEmpty) {
        result.add(SellerSkill(name: item.trim(), stars: 5));
      }
    }
    return result;
  }

  static Map<int, List<SellerSkill>> sellerSkillsByTier(
      Map<String, dynamic> profile) {
    final skills = sellerSkillsFromProfile(profile);
    return {
      5: skills.where((s) => s.stars == 5).toList(),
      4: skills.where((s) => s.stars == 4).toList(),
      3: skills.where((s) => s.stars >= 1 && s.stars <= 3).toList(),
    };
  }

  static int? ageFromDateOfBirth(String? isoDate) {
    if (isoDate == null || isoDate.isEmpty) return null;
    final dob = DateTime.tryParse(isoDate);
    if (dob == null) return null;
    final now = DateTime.now();
    var age = now.year - dob.year;
    if (now.month < dob.month ||
        (now.month == dob.month && now.day < dob.day)) {
      age--;
    }
    return age >= 0 ? age : null;
  }

  /// Address line for the signed-in seller's OWN screens: private street address,
  /// else city/country. For other users' profiles use [publicLocationFromProfile].
  static String? sellerAddressFromProfile(Map<String, dynamic> profile) {
    final sp = _sellerProfileRow(profile);
    final publicAddress = (sp?['address'] as String?)?.trim();
    if (publicAddress != null && publicAddress.isNotEmpty) return publicAddress;

    final private = sellerPrivateDetailsFromProfile(profile);
    final street = (private?['street_address'] as String?)?.trim();
    if (street != null && street.isNotEmpty) return street;

    final legacyParts = [
      profile['city'] as String?,
      profile['country'] as String?,
    ]
        .map((s) => s?.trim())
        .whereType<String>()
        .where((s) => s.isNotEmpty)
        .toList();
    if (legacyParts.isEmpty) return null;
    return legacyParts.join(', ');
  }

  /// Age-consent switch from the signed-in seller's own `my_seller_profile` row.
  static bool sellerShowAgeFromProfile(Map<String, dynamic> profile) {
    return _sellerProfileRow(profile)?['show_age'] == true;
  }

  /// Age of the SIGNED-IN seller from their own private DOB (own profile screens
  /// only). For other users' profiles use [publicAgeFromProfile].
  static int? sellerAgeFromProfile(Map<String, dynamic> profile) {
    final dob = sellerDateOfBirthFromProfile(profile);
    if (dob == null) return null;
    return ageFromDateOfBirth(dob.toIso8601String());
  }

  /// Full DOB for edit form only — not shown in public UI.
  static DateTime? sellerDateOfBirthFromProfile(Map<String, dynamic> profile) {
    // Newer private date of birth, merged in by the screen when it exists.
    final newer = parseDateOfBirth(profile['private_date_of_birth']);
    if (newer != null) return newer;
    final private = sellerPrivateDetailsFromProfile(profile);
    final fromPrivate = parseDateOfBirth(private?['date_of_birth']);
    if (fromPrivate != null) return fromPrivate;

    final sp = _sellerProfileRow(profile);
    if (sp == null) return null;
    final y = sp['birth_year'];
    final m = sp['birth_month'];
    final d = sp['birth_day'];
    if (y is num && m is num && d is num) {
      return DateTime(y.toInt(), m.toInt(), d.toInt());
    }
    return null;
  }

  static DateTime? parseDateOfBirth(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value);
    }
    return null;
  }

  /// Reviews written about [profileId], newest first (includes reviewer display name).
  static Future<List<Map<String, dynamic>>> getReviewsReceived(
      String profileId) async {
    final rows = await _client
        .from('reviews')
        .select(
          'id, rating, comment, created_at, '
          'reviewer:profiles!reviews_reviewer_id_fkey(name, profile_image_url)',
        )
        .eq('reviewed_id', profileId)
        .order('created_at', ascending: false)
        .limit(50);
    return (rows as List<dynamic>)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
  }

  /// Update profile fields
  static Future<void> updateProfile(Map<String, dynamic> updates) async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('Not logged in');

    await _client.from('profiles').update(updates).eq('id', user.id);
    if (_profileCache != null && _cacheUserId == user.id) {
      _profileCache!.addAll(updates);
    }
  }

  /// Upload profile image and update profile_image_url
  static Future<String> uploadProfileImage(File imageFile) async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('Not logged in');

    // Cropper always outputs JPEG; keep a stable object key so upsert replaces.
    const objectPath = 'avatar.jpg';
    final storagePath = '${user.id}/$objectPath';

    try {
      await _client.storage.from('avatars').upload(
            storagePath,
            imageFile,
            fileOptions: const FileOptions(
              upsert: true,
              contentType: 'image/jpeg',
            ),
          );
    } catch (e) {
      final msg = e.toString();
      if (msg.contains('row-level security') ||
          msg.contains('Unauthorized') ||
          msg.contains('403') ||
          msg.contains('Bucket not found') ||
          msg.contains('not found')) {
        throw Exception(
          'Photo upload blocked by Supabase. Open SQL Editor and run '
          'migrations/0033_avatars_storage.sql, then try again.',
        );
      }
      rethrow;
    }

    final imageUrl = _client.storage.from('avatars').getPublicUrl(storagePath);
    // Stable storage path + upsert can leave ImageCache stale; bust it.
    final cacheBusted =
        '${imageUrl.split('?').first}?v=${DateTime.now().millisecondsSinceEpoch}';

    await _client.from('profiles').update({
      'profile_image_url': cacheBusted,
      // New/replaced photo needs a separate admin review from face+ID.
      'profile_photo_status': 'pending',
      'profile_photo_reviewed_at': null,
      'profile_photo_rejection_reason': null,
    }).eq('id', user.id);

    if (_profileCache != null && _cacheUserId == user.id) {
      _profileCache!['profile_image_url'] = cacheBusted;
      _profileCache!['profile_photo_status'] = 'pending';
      _profileCache!['profile_photo_reviewed_at'] = null;
      _profileCache!['profile_photo_rejection_reason'] = null;
    }

    return cacheBusted;
  }
}
