import {
  formatLanguages,
  formatSkills,
  type EmployerVerificationRow,
  type ReviewTrack,
  type VerificationRow,
} from './adminApi'
import { dateLabel, roleLabel } from './format'

export type CheckStatus = 'pending' | 'verified' | 'rejected' | 'none'
export type PeopleTab = 'pending' | 'verified' | 'rejected'

export type Check = {
  status: CheckStatus
  name: string
  url: string | null
  reason: string | null
}

export type Person = {
  id: string
  role: 'seller' | 'client'
  name: string
  email: string | null
  subtitle: string
  submittedAt: string | null
  checks: Record<ReviewTrack, Check>
  facts: [string, string][]
}

function toStatus(raw: string | null | undefined): CheckStatus {
  return raw === 'pending' || raw === 'verified' || raw === 'rejected' ? raw : 'none'
}

/** One waiting check keeps the person in the queue; one rejection outranks an acceptance. */
export function personTab(p: Person): PeopleTab {
  const all = [p.checks.profile.status, p.checks.identity.status]
  if (all.includes('pending')) return 'pending'
  return all.includes('rejected') ? 'rejected' : 'verified'
}

function base(
  row: VerificationRow | EmployerVerificationRow,
  role: Person['role'],
  docName: string,
  docUrl: string | null,
  detail: string | null | undefined,
): Omit<Person, 'facts'> {
  const p = row.profile
  return {
    id: row.user_id,
    role,
    name: p?.name || p?.email || 'No name',
    email: p?.email ?? null,
    subtitle: [roleLabel(role), detail, p?.city].filter(Boolean).join(', '),
    submittedAt: row.submitted_at,
    checks: {
      profile: {
        status: toStatus(p?.profile_photo_status),
        name: 'Profile photo',
        url: p?.profile_image_url ?? null,
        reason: p?.profile_photo_rejection_reason ?? null,
      },
      identity: {
        status: toStatus(p?.verification_status ?? row.status),
        name: docName,
        url: docUrl,
        reason: p?.verification_rejection_reason ?? row.rejection_reason ?? null,
      },
    },
  }
}

const facts = (pairs: [string, string | null | undefined][]) =>
  pairs.map(([k, v]): [string, string] => [k, v && v !== '—' ? v : 'Not given'])

export function fromFreelancer(row: VerificationRow): Person {
  const { profile: p, seller: s, privateDetails: d } = row
  const pad = (n: number) => String(n).padStart(2, '0')
  const birth =
    d?.date_of_birth ||
    (s?.birth_year && s.birth_month && s.birth_day
      ? `${s.birth_year}-${pad(s.birth_month)}-${pad(s.birth_day)}`
      : null)
  const street = d?.street_address
    ? [d.street_address, d.postal_code, d.state].filter(Boolean).join(', ')
    : s?.address
  return {
    ...base(row, 'seller', 'Face + ID', row.selfieUrl, s?.job_title),
    facts: facts([
      ['Email', p?.email],
      ['Phone', p?.phone],
      ['Date of birth', dateLabel(birth)],
      ['Address', street],
      ['Skills', formatSkills(s?.skills)],
      ['Languages', formatLanguages(s?.languages)],
      ['About', s?.about || p?.bio],
    ]),
  }
}

export function fromEmployer(row: EmployerVerificationRow): Person {
  const p = row.profile
  const company = row.company_name || p?.company_name
  const docName =
    row.verify_type === 'company'
      ? 'Company document'
      : row.verify_type === 'personal_id'
        ? 'Personal ID'
        : 'ID or company document'
  return {
    ...base(row, 'client', docName, row.docUrl, company),
    facts: facts([
      ['Email', p?.email],
      ['Phone', p?.phone],
      ['Company', company],
      ['Registration number', row.company_registration_number || p?.company_registration_number],
      ['Website', row.company_website || p?.company_website],
      ['About', p?.bio],
    ]),
  }
}

/** Longest wait first; people without a date (photo only) go last. */
export function byWait(a: Person, b: Person): number {
  const t = (p: Person) => (p.submittedAt ? new Date(p.submittedAt).getTime() : Infinity)
  const [x, y] = [t(a), t(b)]
  return x === y ? a.name.localeCompare(b.name) : x - y
}
