/** Wording shared by the admin pages. Matches the terms used in the app. */

export function roleLabel(role: string | null | undefined): string {
  if (role === 'client') return 'Employer'
  if (role === 'seller') return 'Freelancer'
  return 'User'
}

export function ago(value: string | null | undefined, now = Date.now()): string {
  if (!value) return ''
  const time = new Date(value).getTime()
  if (!Number.isFinite(time)) return ''
  const minutes = Math.floor((now - time) / 60_000)
  if (minutes < 1) return 'just now'
  const [n, unit] =
    minutes < 60
      ? [minutes, 'minute']
      : minutes < 1440
        ? [Math.floor(minutes / 60), 'hour']
        : [Math.floor(minutes / 1440), 'day']
  return `${n} ${unit}${n === 1 ? '' : 's'} ago`
}

export function dateLabel(value: string | null | undefined): string {
  if (!value) return ''
  const d = new Date(value)
  if (Number.isNaN(d.getTime())) return ''
  return d.toLocaleDateString('en-GB', { day: 'numeric', month: 'long', year: 'numeric' })
}

const BASIS: Record<string, string> = {
  per_hour: ' per hour',
  per_day: ' per day',
  per_month: ' per month',
}

export function money(price: number | null, basis?: string | null): string {
  if (price == null) return 'Not given'
  const n = Number(price)
  return `€${Number.isInteger(n) ? n : n.toFixed(2)}${BASIS[basis ?? ''] ?? ''}`
}

export function isBlocked(until: string | null | undefined): boolean {
  if (!until) return false
  const time = new Date(until).getTime()
  return Number.isFinite(time) && time > Date.now()
}

export function errorText(err: unknown): string {
  return err instanceof Error ? err.message : String(err)
}
