import 'dart:async';
import 'dart:ui' show SemanticsRole;

import 'package:flutter/material.dart';
import 'package:freelancer/core/guide/guide_config.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:go_router/go_router.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/auth/role_cache.dart';
import '../core/chat/chat_unread_scope.dart';
import '../core/constants/colors.dart';
import '../core/guide/guide_host.dart';
import '../core/guide/guide_nav_bridge.dart';
import '../core/guide/guide_session.dart';
import '../core/guide/guide_step.dart';
import '../core/onboarding/onboarding_prefs.dart';
import '../core/utils/app_logger.dart';
import '../services/auth_service.dart';
import '../services/pending_signup_details.dart';
import '../services/profile_service.dart';

// Old screens — used during incremental migration
import '../screen/splash screen/mt_splash_screen.dart';
import '../screen/splash screen/onboard.dart';
import '../screen/welcome screen/welcome_screen.dart';
import '../screen/client screen/client_authentication/client_log_in.dart';
import '../screen/client screen/client_authentication/client_sign_up.dart';
import '../screen/client screen/client home/client_home_screen.dart';
import '../screen/client screen/client home/top_seller.dart';
import '../screen/client screen/client orders/client_orders.dart';
import '../screen/client screen/client profile/client_profile.dart';
import '../screen/client screen/client job post/client_job_post.dart';
import '../screen/client screen/client job post/create_new_job_post.dart';
import '../screen/client screen/client job post/job_details.dart';
import '../screen/client screen/client orders/client_order_details.dart';
import '../screen/client screen/applications/client_applications.dart';
import '../screen/client screen/client favourite/client_favourite_list.dart';
import '../screen/client screen/client notification/client_notification.dart';
import '../screen/client screen/client_setting/client_setting.dart';
import '../screen/client screen/client dashboard/client_dashboard.dart';
import '../screen/client screen/client profile/client_profile_details.dart';
import '../screen/client screen/client profile/client_edit_profile_details.dart';
import '../screen/client screen/client profile/employer_verification_screen.dart';
import '../screen/seller screen/seller authentication/seller_log_in.dart';
import '../screen/seller screen/seller authentication/seller_sign_up.dart';
import '../screen/seller screen/seller home/seller_home_screen.dart';
import '../screen/seller screen/orders/seller_orders.dart';
import '../screen/seller screen/orders/seller_order_details.dart';
import '../screen/seller screen/profile/seller_profile.dart';
import '../screen/seller screen/profile/seller_profile_details.dart';
import '../screen/seller screen/profile/seller_edit_profile_details.dart';
import '../screen/seller screen/profile/seller_identity_verification_screen.dart';
import '../screen/seller screen/applications/seller_applications.dart';
import '../screen/seller screen/buyer request/seller_buyer_request.dart';
import '../screen/seller screen/buyer request/buyer_request_details.dart';
import '../screen/seller screen/seller message/chat_list.dart';
import '../screen/seller screen/seller message/chat_inbox_route.dart';
import '../screen/seller screen/notification/seller_notification.dart';
import '../screen/seller screen/setting/seller_setting.dart';
import '../screen/seller screen/seller dashboard/seller_dashboard.dart';
import '../screen/seller screen/setup seller profile/setup_profile.dart';
import '../screen/attendance/attendance_scan_screen.dart';
import '../screen/attendance/seller_attendance_hub_screen.dart';
import '../screen/widgets/auth/update_password_screen.dart';
import '../screen/widgets/invoice/invoice_detail_screen.dart';
import '../screen/widgets/invoice/invoice_details_screen.dart';
import '../screen/widgets/invoice/invoice_list_screen.dart';
import '../screen/widgets/private_details/personal_details_screen.dart';
import '../screen/widgets/platform_contribution_screen.dart';
import '../screen/widgets/shell_tab_header.dart';
import 'route_names.dart';

/// Root navigator for overlays and notification tap navigation.
final rootNavigatorKey = GlobalKey<NavigatorState>();
final _clientShellKey = GlobalKey<NavigatorState>();
final _sellerShellKey = GlobalKey<NavigatorState>();

/// Key on the client shell's Scaffold so descendant screens can open the
/// drawer (e.g. from a hamburger button in the AppHeader).
final clientShellScaffoldKey = GlobalKey<ScaffoldState>();

/// Key on the seller shell's Scaffold (drawer with [SellerProfile]).
final sellerShellScaffoldKey = GlobalKey<ScaffoldState>();

/// Opens the client or seller shell drawer based on the current shell route.
ThemeData sellerShellTheme(ThemeData base) {
  return base.copyWith(
    colorScheme: base.colorScheme.copyWith(
      // AA: bright cyan is decoration only (T-0156); this token carries text
      // and white-on-fill in every widget that reads colorScheme.primary.
      primary: kSecondaryFill,
      secondary: kSellerAccent,
      onPrimary: kWhite,
    ),
    primaryColor: kSecondaryFill,
    scaffoldBackgroundColor: kSellerSurface,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kSecondaryFill,
        foregroundColor: kWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: kSecondaryFill,
      foregroundColor: kWhite,
    ),
    progressIndicatorTheme:
        const ProgressIndicatorThemeData(color: kSecondaryFill),
  );
}

Widget withSellerTheme(BuildContext context, Widget child) {
  return Theme(
    data: sellerShellTheme(Theme.of(context)),
    child: child,
  );
}

void openRoleShellDrawer(BuildContext context) {
  final path = GoRouterState.of(context).uri.path;
  if (path.startsWith('/seller')) {
    sellerShellScaffoldKey.currentState?.openDrawer();
  } else if (path.startsWith('/client')) {
    clientShellScaffoldKey.currentState?.openDrawer();
  }
}

GoRouter createRouter() {
  final supabase = Supabase.instance.client;

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    debugLogDiagnostics: false,
    redirect: (context, state) {
      final session = supabase.auth.currentSession;
      final loggedIn = session != null;
      final location = state.matchedLocation;
      final isSplash = location == '/';
      final isUpdatePassword = location == AppRoutes.updatePassword;
      final isSellerSetup = location == AppRoutes.sellerSetupProfile;
      final isPublicAuthRoute = location.startsWith('/onboard') ||
          location.startsWith('/welcome') ||
          location.startsWith('/auth');

      // Password recovery deep link — force the set-password screen first.
      if (AuthService.passwordRecoveryPending) {
        return isUpdatePassword ? null : AppRoutes.updatePassword;
      }

      // Splash owns its own exit after the Rubik loader animation.
      if (isSplash) {
        return null;
      }

      // Not signed in — first-run onboarding, then welcome / auth
      if (!loggedIn) {
        RoleCache.clear();
        final seenOnboarding = OnboardingPrefs.hasSeen;
        if (!seenOnboarding && location.startsWith('/welcome')) {
          return '/onboard';
        }
        if (seenOnboarding && location.startsWith('/onboard')) {
          return '/welcome';
        }
        if (isUpdatePassword) {
          return '/welcome';
        }
        // Setup requires a session.
        if (isSellerSetup) {
          return '/welcome';
        }
        return isPublicAuthRoute ? null : '/welcome';
      }

      // Source of truth: profiles.role (cached). Never use JWT userMetadata here.
      final role = AuthService.cachedRole;

      // Freelancer must finish account setup before using the app.
      if (role == 'seller' && AuthService.needsSellerOnboarding) {
        return isSellerSetup ? null : AppRoutes.sellerSetupProfile;
      }

      // Already finished setup — don't stay on the setup screen.
      if (isSellerSetup) {
        return AuthService.homePathForRole(role);
      }

      // Signed in — bounce other auth screens to the correct home (splash navigates itself)
      if (isPublicAuthRoute && !isSellerSetup) {
        if (role == null) {
          // Role still loading from profiles; stay put until refresh notifies.
          return null;
        }
        return AuthService.homePathForRole(role);
      }

      // Keep users on the shell that matches their DB role.
      if (role != null) {
        if (role == 'seller' && location.startsWith('/client')) {
          return '/seller';
        }
        if (role == 'client' && location.startsWith('/seller')) {
          return '/client';
        }
      }

      // Seller menu is the shell drawer (removed tab route).
      if (location == '/seller/profile') {
        return '/seller';
      }
      if (location == '/client/profile') {
        return '/client';
      }

      return null;
    },
    refreshListenable:
        _SupabaseAuthRefreshStream(supabase.auth.onAuthStateChange),
    routes: [
      // Splash
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),

      // Auth routes
      GoRoute(path: '/onboard', builder: (context, state) => const OnBoard()),
      GoRoute(
          path: '/welcome', builder: (context, state) => const WelcomeScreen()),
      GoRoute(
          path: '/auth/client/login',
          builder: (context, state) => const ClientLogIn()),
      GoRoute(
          path: '/auth/client/signup',
          builder: (context, state) => const ClientSignUp()),
      GoRoute(
          path: '/auth/seller/login',
          builder: (context, state) => const SellerLogIn()),
      GoRoute(
          path: '/auth/seller/signup',
          builder: (context, state) => const SellerSignUp()),
      GoRoute(
        path: AppRoutes.sellerSetupProfile,
        builder: (context, state) => const SetupSellerProfile(),
      ),
      GoRoute(
        path: AppRoutes.updatePassword,
        builder: (context, state) => const UpdatePasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.personalDetailsEdit,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) =>
            const _PersonalDetailsRoute(),
      ),

      // Client shell with bottom nav
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _ScaffoldWithNavBar(
            persona: ShellPersona.client,
            scaffoldKey: clientShellScaffoldKey,
            drawer: const Drawer(child: ClientProfile()),
            navigationShell: navigationShell,
          );
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: _clientShellKey,
            routes: [
              GoRoute(
                path: '/client',
                builder: (context, state) => const ClientHomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/client/chat',
              builder: (context, state) => const ChatScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/client/talent',
              builder: (context, state) => const TopSeller(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/client/jobs',
              builder: (context, state) => const JobPost(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/client/orders',
              builder: (context, state) => const ClientOrderList(),
            ),
          ]),
        ],
      ),

      // Seller shell with bottom nav
      // Seller shell: blue primary, tinted scaffold (see [kSellerSurface]).
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return Theme(
            data: sellerShellTheme(Theme.of(context)),
            child: _ScaffoldWithNavBar(
              persona: ShellPersona.seller,
              scaffoldKey: sellerShellScaffoldKey,
              drawer: const Drawer(child: SellerProfile()),
              navigationShell: navigationShell,
            ),
          );
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: _sellerShellKey,
            routes: [
              GoRoute(
                path: '/seller',
                builder: (context, state) => const SellerHomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/seller/chat',
              builder: (context, state) => const ChatScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/seller/find-jobs',
              builder: (context, state) => const SellerBuyerRequest(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/seller/orders',
              builder: (context, state) => SellerOrderList(
                initialStatus: state.uri.queryParameters['status'],
              ),
            ),
          ]),
        ],
      ),

      // Client — Applications inbox (outside shell so it pushes over bottom nav).
      GoRoute(
        path: AppRoutes.clientApplications,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const ClientApplications(),
      ),
      GoRoute(
        path: AppRoutes.clientJobCreate,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const CreateNewJobPost(),
      ),
      GoRoute(
        path: AppRoutes.clientJobDetails,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => JobDetails(
          jobPostId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.clientOrderDetails,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => ClientOrderDetails(
          orderId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.clientChatInbox,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => ChatInboxRoute(
          conversationId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.clientFavourites,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const ClientFavList(),
      ),
      GoRoute(
        path: AppRoutes.clientNotifications,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const ClientNotification(),
      ),
      GoRoute(
        path: AppRoutes.clientSettings,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const ClientSetting(),
      ),
      GoRoute(
        path: AppRoutes.clientDashboard,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const ClientDashBoard(),
      ),
      GoRoute(
        path: AppRoutes.clientPlatformShare,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const PlatformContributionScreen(),
      ),
      GoRoute(
        path: AppRoutes.clientProfileDetails,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const ClientProfileDetails(),
      ),
      GoRoute(
        path: AppRoutes.clientProfileEdit,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const ClientEditProfile(),
      ),
      GoRoute(
        path: AppRoutes.clientProfileVerify,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const EmployerVerificationScreen(),
      ),

      // Seller — My Applications (sub-screen, outside the shell so it pushes
      // on top of the bottom-nav scaffold).
      GoRoute(
        path: AppRoutes.sellerApplications,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => withSellerTheme(
          context,
          const SellerApplications(),
        ),
      ),
      GoRoute(
        path: AppRoutes.sellerOrderDetails,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => withSellerTheme(
          context,
          SellerOrderDetails(
            orderId: state.pathParameters['id']!,
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.sellerBuyerRequestDetails,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => BuyerRequestDetails(
          jobPostId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.sellerChatInbox,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => withSellerTheme(
          context,
          ChatInboxRoute(
            conversationId: state.pathParameters['id']!,
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.sellerAttendance,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => withSellerTheme(
          context,
          SellerAttendanceHubScreen(
            highlightJobPostId: state.uri.queryParameters['jobPostId'],
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.sellerAttendanceScan,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => withSellerTheme(
          context,
          AttendanceScanScreen(
            hintJobPostId: state.uri.queryParameters['jobPostId'],
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.sellerNotifications,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) =>
            withSellerTheme(context, const SellerNotification()),
      ),
      GoRoute(
        path: AppRoutes.sellerSettings,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) =>
            withSellerTheme(context, const SellerSetting()),
      ),
      GoRoute(
        path: AppRoutes.sellerInvoiceDetails,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) =>
            withSellerTheme(context, const InvoiceDetailsScreen()),
      ),
      GoRoute(
        path: AppRoutes.sellerInvoices,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) =>
            withSellerTheme(context, const InvoiceListScreen()),
      ),
      GoRoute(
        path: AppRoutes.sellerInvoice,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => withSellerTheme(
          context,
          InvoiceDetailScreen(
            invoiceId: state.pathParameters['id']!,
            isSellerHint: true,
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.clientInvoice,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => InvoiceDetailScreen(
          invoiceId: state.pathParameters['id']!,
          isSellerHint: false,
        ),
      ),
      GoRoute(
        path: AppRoutes.sellerDashboard,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const SellerDashBoard(),
      ),
      GoRoute(
        path: AppRoutes.sellerPlatformShare,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const PlatformContributionScreen(),
      ),
      GoRoute(
        path: AppRoutes.sellerProfileDetails,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) =>
            withSellerTheme(context, const SellerProfileDetails()),
      ),
      GoRoute(
        path: AppRoutes.sellerProfileEdit,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) =>
            withSellerTheme(context, const SellerEditProfile()),
      ),
      GoRoute(
        path: AppRoutes.sellerProfileVerify,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => withSellerTheme(
          context,
          const SellerIdentityVerificationScreen(),
        ),
      ),
    ],
  );
}

/// Shared bottom nav for client and seller shells.
class _ScaffoldWithNavBar extends StatefulWidget {
  final ShellPersona persona;
  final StatefulNavigationShell navigationShell;
  final Widget? drawer;
  final GlobalKey<ScaffoldState>? scaffoldKey;

  const _ScaffoldWithNavBar({
    required this.persona,
    required this.navigationShell,
    this.drawer,
    this.scaffoldKey,
  });

  @override
  State<_ScaffoldWithNavBar> createState() => _ScaffoldWithNavBarState();
}

/// Hosts the 'shell' navigation guide (bar + role tile). The keys live in
/// this State: the widget tree below is rebuilt by a ListenableBuilder on every
/// chat-unread change, so keys created in build would be recreated.
class _ScaffoldWithNavBarState extends State<_ScaffoldWithNavBar>
    with GuideHost<_ScaffoldWithNavBar> {
  final GlobalKey _guideBarKey = GlobalKey();
  final GlobalKey _navBarKey = GlobalKey(); // measured by GuideNavBridge
  // One long-lived key per guided tile index (created once, never in build).
  final Map<int, GlobalKey> _guideTileKeys = {
    for (var i = 1; i <= 4; i++) i: GlobalKey(),
  };

  ShellPersona get persona => widget.persona;
  StatefulNavigationShell get navigationShell => widget.navigationShell;
  Widget? get drawer => widget.drawer;
  GlobalKey<ScaffoldState>? get scaffoldKey => widget.scaffoldKey;

  Color get _accentColor =>
      persona == ShellPersona.client ? kPrimaryText : kSecondaryText;

  // Guided tiles in step order. Client: My Jobs (3), Contracts (4).
  // Seller: Messages (1), Find Jobs (2), Contracts (3).
  List<int> get _guideTileOrder =>
      persona == ShellPersona.client ? const [3, 4] : const [1, 2, 3];

  Map<int, _GuideTileSpec> _guideTileSpecs(AppLocalizations l10n) {
    final client = persona == ShellPersona.client;
    final contracts = _GuideTileSpec(
      _guideTileKeys[client ? 4 : 3]!,
      l10n.guideShellContractsTitle,
      client
          ? l10n.guideShellContractsDesc
          : l10n.guideShellSellerContractsDesc,
    );
    if (client) {
      return {
        3: _GuideTileSpec(_guideTileKeys[3]!, l10n.guideShellMyJobsTitle,
            l10n.guideShellMyJobsDesc),
        4: contracts,
      };
    }
    return {
      1: _GuideTileSpec(_guideTileKeys[1]!, l10n.guideShellMessagesTitle,
          l10n.guideShellMessagesDesc),
      2: _GuideTileSpec(_guideTileKeys[2]!, l10n.guideShellFindJobsTitle,
          l10n.guideShellFindJobsDesc),
      3: contracts,
    };
  }

  @override
  String get guideScreenId => 'shell';
  @override
  String get guideRole => persona == ShellPersona.client ? 'client' : 'seller';
  @override
  int get guideVersion => 2;

  /// Runs after the Home guide is done for this session (seen, finished,
  /// skipped or given up), never together with it (GuideSession).
  @override
  bool get guideDataReady =>
      GuideSession.instance.homeSettled &&
      !GuideSession.instance.shellSuppressed;
  @override
  String get guideSkipLabel => context.l10n.guideSkip;
  @override
  String get guideNextLabel => context.l10n.guideNext;
  @override
  String get guideDoneLabel => context.l10n.guideDone;

  int _navItemCount = 0; // set in build from the real item list

  late final GuideNavHandle _navHandle = GuideNavHandle(
    barKey: _navBarKey,
    tabCount: () => _navItemCount,
    onTab: (i) => navigationShell.goBranch(
      i,
      initialLocation: i == navigationShell.currentIndex,
    ),
    isVisible: () => mounted && (ModalRoute.of(context)?.isCurrent ?? true),
  );

  @override
  void initState() {
    super.initState();
    GuideNavBridge.register(_navHandle);
  }

  @override
  void dispose() {
    GuideNavBridge.unregister(_navHandle);
    // Sign-out happens from the drawer, so the shell usually goes away with
    // the drawer open and onDrawerChanged(false) never fires. Clear the flag
    // so the next shell (e.g. another account) is not blocked from guides.
    GuideSession.drawerOpen.value = false;
    super.dispose();
  }

  @override
  List<GuideStep> buildGuideSteps(BuildContext context) {
    final l10n = context.l10n;
    final specs = _guideTileSpecs(l10n);
    return [
      GuideStep(
          key: _guideBarKey,
          targetNearBottom: true,
          title: l10n.guideShellTabsTitle,
          description: l10n.guideShellTabsDesc),
      for (final i in _guideTileOrder)
        GuideStep(
            key: specs[i]!.key,
            targetNearBottom: true,
            title: specs[i]!.title,
            description: specs[i]!.description),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final chatUnread = ChatUnreadScope.of(context);

    return ListenableBuilder(
      listenable: chatUnread,
      builder: (context, _) {
        final unread = chatUnread.totalUnread;
        final items = persona == ShellPersona.client
            ? _clientNavItems(context, unread)
            : _sellerNavItems(context, unread);
        _navItemCount = items.length;

        return guideBackScope(Scaffold(
          key: scaffoldKey,
          backgroundColor: kWhite,
          extendBody: false,
          drawer: drawer,
          onDrawerChanged: (open) => GuideSession.drawerOpen.value = open,
          body: navigationShell,
          bottomNavigationBar: _ShellBottomNav(
            guideScope: guideScope,
            guideBarKey: _guideBarKey,
            measureKey: _navBarKey,
            guideTiles: _guideTileSpecs(context.l10n),
            guideBarTitle: context.l10n.guideShellTabsTitle,
            guideBarDescription: context.l10n.guideShellTabsDesc,
            accent: _accentColor,
            currentIndex: navigationShell.currentIndex,
            items: items,
            onTap: (i) => navigationShell.goBranch(
              i,
              initialLocation: i == navigationShell.currentIndex,
            ),
          ),
        ));
      },
    );
  }
}

class _ShellNavItem {
  const _ShellNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  final Widget icon;
  final Widget activeIcon;
  final String label;
}

List<_ShellNavItem> _clientNavItems(BuildContext context, int chatUnread) {
  final l10n = context.l10n;
  return [
    _ShellNavItem(
      icon: const Icon(Icons.home_outlined),
      activeIcon: const Icon(Icons.home_rounded),
      label: l10n.home,
    ),
    _ShellNavItem(
      icon: _badgedNavIcon(Icons.chat_bubble_outline, chatUnread),
      activeIcon: _badgedNavIcon(Icons.chat_bubble, chatUnread),
      label: l10n.message,
    ),
    _ShellNavItem(
      icon: const Icon(Icons.people_outline),
      activeIcon: const Icon(Icons.people_rounded),
      label: l10n.talent,
    ),
    _ShellNavItem(
      icon: const Icon(Icons.work_outline),
      activeIcon: const Icon(Icons.work_rounded),
      label: l10n.myJobs,
    ),
    _ShellNavItem(
      icon: const Icon(Icons.description_outlined),
      activeIcon: const Icon(Icons.description_rounded),
      label: l10n.contracts,
    ),
  ];
}

List<_ShellNavItem> _sellerNavItems(BuildContext context, int chatUnread) {
  final l10n = context.l10n;
  return [
    _ShellNavItem(
      icon: const Icon(Icons.home_outlined),
      activeIcon: const Icon(Icons.home_rounded),
      label: l10n.home,
    ),
    _ShellNavItem(
      icon: _badgedNavIcon(Icons.chat_bubble_outline, chatUnread),
      activeIcon: _badgedNavIcon(Icons.chat_bubble, chatUnread),
      label: l10n.message,
    ),
    _ShellNavItem(
      icon: const Icon(Icons.search),
      activeIcon: const Icon(Icons.search_rounded),
      label: l10n.findJobs,
    ),
    _ShellNavItem(
      icon: const Icon(Icons.description_outlined),
      activeIcon: const Icon(Icons.description_rounded),
      label: l10n.contracts,
    ),
  ];
}

Widget _badgedNavIcon(IconData icon, int count) {
  if (count <= 0) return Icon(icon);
  return Badge(
    label: Text(
      count > 9 ? '9+' : '$count',
      style: const TextStyle(fontSize: 10),
    ),
    child: Icon(icon),
  );
}

/// Builds the shell bottom nav so tests can read which tab is selected.
@visibleForTesting
Widget debugShellBottomNav({
  required int currentIndex,
  required List<String> labels,
}) {
  return _ShellBottomNav(
    accent: kPrimaryText,
    currentIndex: currentIndex,
    items: [
      for (final label in labels)
        _ShellNavItem(
          icon: const Icon(Icons.circle_outlined),
          activeIcon: const Icon(Icons.circle),
          label: label,
        ),
    ],
    onTap: (_) {},
  );
}

/// Key and copy of one guided bottom-nav tile.
class _GuideTileSpec {
  const _GuideTileSpec(this.key, this.title, this.description);
  final GlobalKey key;
  final String title;
  final String description;
}

/// Compact shell bottom nav — clear selected state, tight safe-area padding.
class _ShellBottomNav extends StatelessWidget {
  const _ShellBottomNav({
    this.guideScope,
    this.guideBarKey,
    this.measureKey,
    this.guideTiles = const {},
    this.guideBarTitle,
    this.guideBarDescription,
    required this.accent,
    required this.currentIndex,
    required this.items,
    required this.onTap,
  });

  // Guide wiring: long-lived keys owned by [_ScaffoldWithNavBarState].
  // All null in tests (debugShellBottomNav): the bar then renders plainly.
  final String? guideScope;
  final GlobalKey? guideBarKey;
  final GlobalKey? measureKey;
  final Map<int, _GuideTileSpec> guideTiles;
  final String? guideBarTitle;
  final String? guideBarDescription;

  final Color accent;
  final int currentIndex;
  final List<_ShellNavItem> items;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final barKey = guideBarKey;
    if (barKey == null) return _bar(bottomInset);

    return Showcase(
      key: barKey,
      scope: guideScope,
      title: guideBarTitle,
      description: guideBarDescription,
      tooltipPadding: GuideConfig.tooltipPadding,
      titleAlignment: GuideConfig.tooltipTextAlignment,
      descriptionAlignment: GuideConfig.tooltipTextAlignment,
      titleTextStyle: GuideConfig.titleStyle(),
      descTextStyle: GuideConfig.descStyle(),
      targetBorderRadius: BorderRadius.zero,
      targetShapeBorder: const RoundedRectangleBorder(),
      child: _bar(bottomInset),
    );
  }

  Widget _bar(double bottomInset) {
    return Material(
      key: measureKey,
      color: kWhite,
      elevation: 0,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: kWhite,
          border: const Border(
            top: BorderSide(color: kBorderColorTextField, width: 0.8),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Semantics(
          role: SemanticsRole.tabBar,
          explicitChildNodes: true,
          container: true,
          child: Padding(
            padding:
                EdgeInsets.fromLTRB(6, 6, 6, bottomInset > 0 ? bottomInset : 8),
            // Nav labels are capped at 1.25x (iOS/Android tab-bar practice):
            // 5 tabs on a 375dp phone cannot hold larger text. Semantics
            // labels stay full, and a label that still does not fit is hidden
            // behind a tooltip instead of being cut mid-word.
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.25,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // One shared label scale for the whole bar: every tab label
                  // has the same size (T-0159 N4).
                  final labelScale = navLabelScale(
                    labels: [for (final it in items) it.label],
                    tileWidth: constraints.maxWidth / items.length,
                    ambientScale: MediaQuery.textScalerOf(context).scale(1.0),
                    textDirection: Directionality.of(context),
                  );
                  return Row(
                    children: [
                      for (var i = 0; i < items.length; i++)
                        Expanded(
                          child: _wrapTile(
                            i,
                            _ShellBottomNavTile(
                              item: items[i],
                              selected: i == currentIndex,
                              accent: accent,
                              labelScale: labelScale,
                              onTap: () => onTap(i),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _wrapTile(int index, Widget tile) {
    final spec = guideTiles[index];
    if (spec == null) return tile;
    return Showcase(
      key: spec.key,
      scope: guideScope,
      title: spec.title,
      description: spec.description,
      tooltipPadding: GuideConfig.tooltipPadding,
      titleAlignment: GuideConfig.tooltipTextAlignment,
      descriptionAlignment: GuideConfig.tooltipTextAlignment,
      titleTextStyle: GuideConfig.titleStyle(ambientCap: 1.25),
      descTextStyle: GuideConfig.descStyle(ambientCap: 1.25),
      targetBorderRadius: BorderRadius.circular(14),
      child: tile,
    );
  }
}

/// Uniform text scale for all labels of one bottom nav bar: the system scale
/// (already capped by the caller), reduced just enough that the LONGEST label
/// fits one line in [tileWidth], never below 0.8 (a label that still does not
/// fit is shrunk by a FittedBox in its tile; it is never hidden or wrapped).
@visibleForTesting
double navLabelScale({
  required List<String> labels,
  required double tileWidth,
  required double ambientScale,
  required TextDirection textDirection,
}) {
  final key = '${labels.join('\u0001')}|$tileWidth|$ambientScale|'
      '${textDirection.index}';
  final hit = _navLabelScaleCache[key];
  if (hit != null) return hit;
  final v = _navLabelScaleCompute(
    labels: labels,
    tileWidth: tileWidth,
    ambientScale: ambientScale,
    textDirection: textDirection,
  );
  if (_navLabelScaleCache.length > 32) _navLabelScaleCache.clear();
  return _navLabelScaleCache[key] = v;
}

final Map<String, double> _navLabelScaleCache = <String, double>{};

double _navLabelScaleCompute({
  required List<String> labels,
  required double tileWidth,
  required double ambientScale,
  required TextDirection textDirection,
}) {
  const style =
      TextStyle(fontSize: 11, fontWeight: FontWeight.w700, height: 1.1);
  var widest = 0.0;
  for (final l in labels) {
    final tp = TextPainter(
      text: TextSpan(text: l, style: style),
      maxLines: 1,
      textDirection: textDirection,
    )..layout();
    if (tp.width > widest) widest = tp.width;
    tp.dispose();
  }
  if (widest <= 0) return ambientScale;
  final fit = (tileWidth - 4) / widest;
  final floor = fit < 0.8 ? 0.8 : fit;
  return ambientScale < floor ? ambientScale : floor;
}

class _ShellBottomNavTile extends StatelessWidget {
  const _ShellBottomNavTile({
    required this.item,
    required this.selected,
    required this.accent,
    required this.labelScale,
    required this.onTap,
  });

  final _ShellNavItem item;
  final bool selected;
  final Color accent;
  final double labelScale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? accent : kLightNeutralColor;
    final labelStyle = TextStyle(
      color: color,
      fontSize: 11,
      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
      height: 1.1,
    );

    // The pill is as wide as the bold label when that is wider than the icon
    // (IntrinsicWidth + stretch), so a long NL label such as "Overeenkomsten"
    // never sticks out past the selected pill. The parent's tile width caps
    // the pill; the FittedBox below then scales the label to the pill.
    final icon = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: selected ? accent.withValues(alpha: 0.12) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      // heightFactor: 1 centres the icon horizontally without letting the pill
      // grow to the full height on offer (a Container `alignment` would, and
      // that ballooned the whole bottom bar).
      child: Align(
        heightFactor: 1,
        child: IconTheme(
          data: IconThemeData(color: color, size: 22),
          child: selected ? item.activeIcon : item.icon,
        ),
      ),
    );

    final label = FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        item.label,
        maxLines: 1,
        softWrap: false,
        textAlign: TextAlign.center,
        textScaler: TextScaler.linear(labelScale),
        style: labelStyle,
      ),
    );

    final tile = InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        // heightFactor: 1 — a plain Center takes all the height the bottom-nav
        // slot offers and hid the page body (T-0170 round 2 device check).
        child: Align(
          heightFactor: 1,
          child: IntrinsicWidth(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                icon,
                const SizedBox(height: 2),
                label,
              ],
            ),
          ),
        ),
      ),
    );

    return Semantics(
      role: SemanticsRole.tab,
      selected: selected,
      label: item.label,
      onTap: onTap,
      child: ExcludeSemantics(child: tile),
    );
  }
}

/// Builds [PersonalDetailsScreen] with the role colour and navigation (T-0172).
class _PersonalDetailsRoute extends StatelessWidget {
  const _PersonalDetailsRoute();

  @override
  Widget build(BuildContext context) {
    final role = AuthService.cachedRole;
    final accent = role == 'seller' ? kSellerPrimary : kPrimaryColor;
    void done() {
      if (context.canPop()) context.pop();
    }

    return PersonalDetailsScreen(
      accent: accent,
      onDone: done,
      onSignOut: AuthService.signOut,
      fallbackDobLoader:
          role == 'seller' ? ProfileService.getOwnOldSellerDateOfBirth : null,
    );
  }
}

/// Bridges Supabase auth + [profiles.role] loading to GoRouter redirects.
class _SupabaseAuthRefreshStream extends ChangeNotifier {
  _SupabaseAuthRefreshStream(Stream<AuthState> stream) {
    _subscription = stream.listen((authState) {
      unawaited(_onAuthEvent(authState));
    });
    // Cold start: session may already exist before the first stream event.
    if (Supabase.instance.client.auth.currentSession != null) {
      unawaited(_ensureRoleCached());
    }
  }

  late final StreamSubscription<AuthState> _subscription;

  Future<void> _onAuthEvent(AuthState authState) async {
    if (authState.event == AuthChangeEvent.passwordRecovery) {
      AuthService.passwordRecoveryPending = true;
    }

    final session = authState.session;
    if (session == null) {
      RoleCache.clear();
      AuthService.passwordRecoveryPending = false;
      unawaited(PendingSignupDetails.purgeIfStale());
      notifyListeners();
      return;
    }
    await _ensureRoleCached();
  }

  Future<void> _ensureRoleCached() async {
    try {
      await AuthService.getUserRole(forceRefresh: true);
    } catch (e, st) {
      AppLogger.error('Router.ensureRoleCached', e, st);
      // Keep previous cache if refresh fails; redirect will wait or use last value.
    }
    notifyListeners();
    // Save the date of birth and consent typed at sign-up (kept in secure
    // storage until the email was confirmed). Never throws, never blocks the
    // router: it runs after the redirect was released.
    await PendingSignupDetails.flushFor(
        Supabase.instance.client.auth.currentUser?.email);
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
