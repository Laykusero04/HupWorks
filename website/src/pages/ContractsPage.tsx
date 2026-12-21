import { useCallback, useEffect, useRef, useState } from 'react'
import { useSearchParams } from 'react-router-dom'
import { useAdminData } from '../components/AdminData'
import { LoadingState } from '../components/LoadingState'
import { PageHeader } from '../components/PageHeader'
import { StatusAlert } from '../components/StatusAlert'
import { ContractDialog } from '../components/UserDialogs'
import { Empty, RefreshButton, Segments } from '../components/ui'
import { fetchContracts, type ContractRow, type ContractTab } from '../lib/adminApi'
import { ago, errorText, money } from '../lib/format'
import { contractStatus } from '../lib/reports'

const TEXT: Record<ContractTab, { subtitle: string; when: string; empty: string }> = {
  unpaid: {
    subtitle: 'The work is finished, but payment isn’t marked as received.',
    when: 'Finished',
    empty: 'Every finished job has payment confirmed',
  },
  cancel: {
    subtitle: 'One side asked to cancel and the other hasn’t answered.',
    when: 'Asked',
    empty: 'No one is waiting to cancel',
  },
  active: { subtitle: 'Work that is going on now.', when: 'Started', empty: 'No contracts in progress' },
}

export function ContractsPage() {
  const { overview, flush, refreshOverview } = useAdminData()
  const [params, setParams] = useSearchParams()
  const raw = params.get('tab')
  const tab: ContractTab = raw === 'cancel' || raw === 'active' ? raw : 'unpaid'
  const [rows, setRows] = useState<ContractRow[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState<string | null>(null)
  const [open, setOpen] = useState<ContractRow | null>(null)
  const request = useRef(0)

  const load = useCallback(async () => {
    const mine = ++request.current
    setLoading(true)
    setError(null)
    try {
      await flush()
      const res = await fetchContracts(tab)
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

  const text = TEXT[tab]
  const count = (n: number | undefined) => (n == null ? '' : ` (${n})`)
  const when = (c: ContractRow) =>
    ago(tab === 'unpaid' ? c.completed_at : tab === 'cancel' ? c.cancellation_requested_at : c.created_at)

  return (
    <div>
      <PageHeader
        title="Contracts"
        subtitle={text.subtitle}
        actions={
          <RefreshButton
            onClick={() => {
              void load()
              void refreshOverview()
            }}
            busy={loading}
          />
        }
      />
      <div className="hw-bar">
        <Segments<ContractTab>
          label="Contract status"
          value={tab}
          options={[
            ['unpaid', `Payment not confirmed${count(overview?.unpaidContracts)}`],
            ['cancel', `Wants to cancel${count(overview?.cancelContracts)}`],
            ['active', `In progress${count(overview?.activeContracts)}`],
          ]}
          onChange={(next) => setParams({ tab: next }, { replace: true })}
        />
      </div>
      {error && <StatusAlert title="Couldn’t load the contracts">{error}</StatusAlert>}
      {loading && <LoadingState />}
      {!loading && !error && rows.length === 0 && <Empty title={text.empty} />}
      {!loading && rows.length > 0 && (
        <>
          {rows.length >= 200 && <p className="hw-mute mb-2">Only the first 200 contracts are shown.</p>}
          <div className="hw-card">
            <table className="hw-table">
              <thead>
                <tr>
                  <th>Job</th>
                  <th>Employer</th>
                  <th>Freelancer</th>
                  <th>Price</th>
                  <th>{text.when}</th>
                  <th>
                    <span className="visually-hidden">Open</span>
                  </th>
                </tr>
              </thead>
              <tbody>
                {rows.map((c) => (
                  <tr key={c.id}>
                    <td>
                      <b>{c.title || 'No job title'}</b>
                      {c.status === 'delivered' && (
                        <div className="hw-mute hw-sm">{contractStatus(c)[0]}</div>
                      )}
                    </td>
                    <td data-label="Employer">{c.employer?.name || 'Unknown'}</td>
                    <td data-label="Freelancer">{c.freelancer?.name || 'Unknown'}</td>
                    <td data-label="Price">{money(c.price, c.price_basis)}</td>
                    <td data-label={text.when}>{when(c) || 'Unknown'}</td>
                    <td className="hw-right">
                      <button
                        type="button"
                        className="hw-btn"
                        aria-label={`Open contract ${c.title || ''}`}
                        onClick={() => setOpen(c)}
                      >
                        Open
                      </button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </>
      )}
      {open && <ContractDialog contract={open} onClose={() => setOpen(null)} />}
    </div>
  )
}
