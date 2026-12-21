import type { ReactNode } from 'react'
import type { CheckStatus } from '../lib/people'

const STATUS: Record<CheckStatus, [string, string]> = {
  pending: ['Waiting', 'hw-wait'],
  verified: ['Accepted', 'hw-ok'],
  rejected: ['Rejected', 'hw-no'],
  none: ['Not added', ''],
}

export function StatusTag({ status }: { status: CheckStatus }) {
  const [label, tone] = STATUS[status]
  return <span className={`hw-tag ${tone}`}>{label}</span>
}

export function Segments<T extends string>({
  label,
  value,
  options,
  onChange,
}: {
  label: string
  value: T
  options: [T, string][]
  onChange: (value: T) => void
}) {
  return (
    <div className="hw-seg" role="group" aria-label={label}>
      {options.map(([key, text]) => (
        <button key={key} type="button" aria-pressed={value === key} onClick={() => onChange(key)}>
          {text}
        </button>
      ))}
    </div>
  )
}

export function SearchBox({
  value,
  onChange,
  label,
}: {
  value: string
  onChange: (value: string) => void
  label: string
}) {
  return (
    <input
      type="search"
      className="hw-search"
      aria-label={label}
      placeholder={label}
      value={value}
      onChange={(e) => onChange(e.target.value)}
    />
  )
}

export function RefreshButton({ onClick, busy }: { onClick: () => void; busy: boolean }) {
  return (
    <button type="button" className="hw-btn" onClick={onClick} disabled={busy}>
      <i className="bi bi-arrow-clockwise me-2" aria-hidden />
      Refresh
    </button>
  )
}

export function Facts({ items }: { items: [string, ReactNode][] }) {
  return (
    <dl className="hw-facts">
      {items.map(([k, v]) => (
        <div key={k}>
          <dt>{k}</dt>
          <dd>{v}</dd>
        </div>
      ))}
    </dl>
  )
}

export function Empty({ title, children }: { title: string; children?: ReactNode }) {
  return (
    <div className="hw-card hw-empty">
      <b>{title}</b>
      {children}
    </div>
  )
}
