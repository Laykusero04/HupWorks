import { useCallback, useEffect, useRef, useState } from 'react'
import { useAdminData } from '../components/AdminData'
import { LoadingState } from '../components/LoadingState'
import { PageHeader } from '../components/PageHeader'
import { StatusAlert } from '../components/StatusAlert'
import { BlockDialog, ContractDialog, UserDialog } from '../components/UserDialogs'
import { Empty, RefreshButton, Segments } from '../components/ui'
import { fetchReports, fetchUser, updateReport, type ReportRow, type ReportTab } from '../lib/adminApi'
import { ago, errorText, isBlocked, money, roleLabel } from '../lib/format'
import { automaticAdvice, contractStatus, isAutomatic } from '../lib/reports'

const isOpen = (r: ReportRow) => r.status === 'open' || r.status === 'reviewing'

type Dialog =
  | { kind: 'user'; id: string }
  | { kind: 'contract'; id: string }
  | { kind: 'block'; id: string; name: string }
  | null

export function ReportsPage() {
  const { hold, flush } = useAdminData()
  const [tab, setTab] = useState<ReportTab>('open')
  const [rows, setRows] = useState<ReportRow[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState<string | null>(null)
  const [pickedId, setPickedId] = useState<string | null>(null)
  const [dialog, setDialog] = useState<Dialog>(null)
  const [blocked, setBlocked] = useState<{ id: string; value: boolean } | null>(null)
  const [userVersion, setUserVersion] = useState(0)
  const request = useRef(0)

  const load = useCallback(async () => {
    const mine = ++request.current
    setLoading(true)
    setError(null)
    try {
      await flush()
      const res = await fetchReports(tab)
      if (mine === request.current) setRows(res.rows)
    } catch (err) {
      if (mine === request.current) {
        setRows([])
        setError(errorText(err))
      }
    } finally {
      if (mine === request.current) setLoading(false)
    }
  }, [tab, flush])

  useEffect(() => {
    void load()
  }, [load])

  // A report you just closed stays on screen until you pick another one, so a
  // double-click can never close the next report.
  const inTab = (r: ReportRow) => isOpen(r) === (tab === 'open')
  const report = rows.find((r) => r.id === pickedId) ?? rows[0]
  const next = rows.find((r) => r.id !== report?.id && inTab(r))
  const automatic = Boolean(report) && isAutomatic(report)
  const reportedId = report?.reported_user_id ?? null

  // Is the reported user already blocked? Decides whether "Block" is offered.
  useEffect(() => {
    if (!reportedId) return
    let active = true
    fetchUser(reportedId)
      .then((u) => active && setBlocked({ id: reportedId, value: isBlocked(u.banned_until) }))
      .catch(() => active && setBlocked(null))
    return () => {
      active = false
    }
  }, [reportedId, userVersion])

  function close(row: ReportRow, status: 'resolved' | 'dismissed' | 'open') {
    const set = (next: string) =>
      setRows((prev) => prev.map((r) => (r.id === row.id ? { ...r, status: next } : r)))
    hold(
      status === 'open'
        ? 'Report moved back to “To handle”'
        : status === 'resolved'
          ? 'Report marked as solved'
          : 'Report closed, no action needed',
      { commit: () => updateReport(row.id, status), revert: () => set(row.status) },
    )
    set(status)
    setPickedId(row.id)
  }

  const reportedBlocked = blocked?.id === reportedId ? blocked?.value : undefined
  const reportedName = report?.reported?.name || report?.reported?.email || 'this user'

  return (
    <div>
      <PageHeader
        title="Reports"
        subtitle="Problems users reported in the app."
        actions={<RefreshButton onClick={() => void load()} busy={loading} />}
      />
      <div className={`hw-bar${pickedId && report ? ' hw-hide-sm' : ''}`}>
        <Segments<ReportTab>
          label="Status"
          value={tab}
          options={[
            ['open', 'To handle'],
            ['handled', 'Handled'],
          ]}
          onChange={(next) => {
            setTab(next)
            setPickedId(null)
          }}
        />
      </div>
      {error && <StatusAlert title="Couldn’t load the reports">{error}</StatusAlert>}
      {!loading && rows.length >= 100 && <p className="hw-mute mb-2">Only 100 reports are shown.</p>}
      {loading && <LoadingState />}
      {!loading && !error && !report && (
        <Empty title={tab === 'open' ? 'No reports to handle' : 'No handled reports yet'}>
          {tab === 'open' ? 'New reports will show up here.' : null}
        </Empty>
      )}
      {!loading && report && (
        <div className={`hw-split${pickedId ? ' hw-show' : ''}`}>
          <div className="hw-card hw-list">
            {rows.map((r) => (
              <button
                key={r.id}
                type="button"
                aria-current={r.id === report.id ? 'true' : undefined}
                onClick={() => setPickedId(r.id)}
              >
                <span className="hw-row">
                  <b>{r.reason}</b>
                  {inTab(r) ? (
                    <span className="hw-mute hw-sm">{ago(r.created_at)}</span>
                  ) : (
                    <span className="hw-tag">Done</span>
                  )}
                </span>
                <span className="hw-mute hw-sm">
                  About {r.reported?.name || r.reported?.email || r.job_title || 'a deleted user'}
                  {isAutomatic(r) && ', sent automatically'}
                </span>
              </button>
            ))}
          </div>
          <article className="hw-card hw-detail" aria-label={report.reason}>
            <button type="button" className="hw-link hw-back" onClick={() => setPickedId(null)}>
              Back to list
            </button>
            <div className="hw-between">
              <h2>{report.reason}</h2>
              <p className="hw-mute hw-sm">Sent {ago(report.created_at)}</p>
            </div>
            {automatic ? (
              <div className="hw-box hw-plain">
                <b>
                  Sent automatically when {report.reporter?.name || 'a user'} blocked{' '}
                  {report.reported?.name || 'another user'}.
                </b>{' '}
                They still had an unfinished or unpaid job together. Nobody wrote this report, so it
                doesn’t mean someone did something wrong.
              </div>
            ) : (
              <p className="hw-text">{report.details || 'They didn’t write any details.'}</p>
            )}
            <div className="hw-docs">
              <Party label="Reported by" person={report.reporter} onOpen={(id) => setDialog({ kind: 'user', id })} />
              <Party
                label="About"
                person={report.reported}
                blocked={reportedBlocked}
                onOpen={(id) => setDialog({ kind: 'user', id })}
              />
            </div>
            {report.job_title && (
              <p>
                <b>Job:</b> {report.job_title}
              </p>
            )}
            {report.pair_blocked && <p className="hw-mute">One of these users has blocked the other in the app.</p>}
            {report.order && (
              <div className="hw-box hw-plain hw-between">
                <span>
                  <b>Linked contract:</b> {money(report.order.price)}{' '}
                  <span className={`hw-tag ${contractStatus(report.order)[1]}`}>
                    {contractStatus(report.order)[0]}
                  </span>
                </span>
                <button
                  type="button"
                  className="hw-link"
                  onClick={() => setDialog({ kind: 'contract', id: report.order!.id })}
                >
                  Open contract
                </button>
              </div>
            )}
            {automatic && isOpen(report) && (
              <p>
                <b>What to do:</b> {automaticAdvice(report.order)}
              </p>
            )}
            {!inTab(report) ? (
              <div className="hw-between">
                <span className="hw-tag hw-ok">
                  {isOpen(report) ? 'Open again' : report.status === 'resolved' ? 'Solved' : 'No action needed'}
                </span>
                <button
                  type="button"
                  className="hw-btn"
                  onClick={() => {
                    setPickedId(next?.id ?? null)
                    if (!next) void load()
                    window.scrollTo(0, 0)
                  }}
                >
                  {next ? 'Next report' : 'Back to the list'}
                </button>
              </div>
            ) : isOpen(report) ? (
              <div className="hw-acts">
                <button type="button" className="hw-btn hw-primary" onClick={() => close(report, 'resolved')}>
                  Mark as solved
                </button>
                <button type="button" className="hw-btn" onClick={() => close(report, 'dismissed')}>
                  No action needed
                </button>
                {report.reported && reportedBlocked === false && (
                  <button
                    type="button"
                    className="hw-btn hw-bad"
                    onClick={() => setDialog({ kind: 'block', id: report.reported!.id, name: reportedName })}
                  >
                    Block {reportedName}
                  </button>
                )}
              </div>
            ) : (
              <div className="hw-between">
                <span className="hw-tag hw-ok">
                  {report.status === 'resolved' ? 'Solved' : 'No action needed'}
                </span>
                <button type="button" className="hw-link" onClick={() => close(report, 'open')}>
                  Open again
                </button>
              </div>
            )}
          </article>
        </div>
      )}

      {dialog?.kind === 'user' && (
        <UserDialog
          key={dialog.id}
          id={dialog.id}
          onClose={() => setDialog(null)}
          onChanged={() => {
            setUserVersion((v) => v + 1)
            void load()
          }}
        />
      )}
      {dialog?.kind === 'contract' && <ContractDialog id={dialog.id} onClose={() => setDialog(null)} />}
      {dialog?.kind === 'block' && (
        <BlockDialog
          user={{ id: dialog.id, name: dialog.name }}
          blocked={false}
          onClose={() => setDialog(null)}
          onDone={() => {
            setDialog(null)
            setUserVersion((v) => v + 1)
          }}
        />
      )}
    </div>
  )
}

function Party({
  label,
  person,
  blocked,
  onOpen,
}: {
  label: string
  person: ReportRow['reporter']
  blocked?: boolean
  onOpen: (id: string) => void
}) {
  return (
    <div className="hw-party">
      <div className="hw-mute hw-sm">{label}</div>
      {person ? (
        <>
          <b>{person.name || person.email || 'No name'}</b> {blocked && <span className="hw-tag hw-no">Blocked</span>}
          <br />
          <span className="hw-mute hw-sm">{roleLabel(person.role)}</span>
          <br />
          <button
            type="button"
            className="hw-link"
            aria-label={`Open user ${person.name || person.email || ''}`}
            onClick={() => onOpen(person.id)}
          >
            Open user
          </button>
        </>
      ) : (
        <b>No user linked</b>
      )}
    </div>
  )
}
