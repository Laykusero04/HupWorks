import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { useAdminData } from '../components/AdminData'
import { LoadingState } from '../components/LoadingState'
import { PageHeader } from '../components/PageHeader'
import { StatusAlert } from '../components/StatusAlert'
import { Empty, RefreshButton } from '../components/ui'

export function HomePage() {
  const { overview, overviewError, refreshOverview, flush } = useAdminData()
  const [busy, setBusy] = useState(false)

  async function refresh() {
    setBusy(true)
    await flush()
    await refreshOverview()
    setBusy(false)
  }

  useEffect(() => {
    void refresh()
    // Once per visit.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [])

  const todo = overview
    ? [
        {
          n: overview.peopleWaiting,
          title: 'People waiting to be checked',
          text: 'New employers can’t post jobs until you accept them.',
          go: 'Check people',
          to: '/people',
        },
        {
          n: overview.openReports,
          title: 'Reports to handle',
          text: 'Someone reported a problem with another user or a job.',
          go: 'Open reports',
          to: '/reports',
        },
        {
          n: overview.unpaidContracts,
          title: 'Finished jobs without payment confirmed',
          text: 'The work is done, but payment isn’t marked as received.',
          go: 'See contracts',
          to: '/contracts?tab=unpaid',
        },
        {
          n: overview.cancelContracts,
          title: 'Cancellations waiting for an answer',
          text: 'One side asked to cancel.',
          go: 'See contracts',
          to: '/contracts?tab=cancel',
        },
      ].filter((t) => t.n > 0)
    : []

  return (
    <div>
      <PageHeader
        title="Home"
        subtitle="What needs your attention today."
        actions={<RefreshButton onClick={() => void refresh()} busy={busy} />}
      />
      {overviewError && <StatusAlert title="Couldn’t load the latest numbers">{overviewError}</StatusAlert>}
      {!overview && !overviewError && <LoadingState />}
      {overview && (
        <>
          {todo.length ? (
            <ul className="hw-card hw-todo">
              {todo.map((t) => (
                <li key={t.title}>
                  <Link to={t.to}>
                    <span className="hw-num">{t.n}</span>
                    <span>
                      <b>{t.title}</b>
                      <br />
                      <span className="hw-mute">{t.text}</span>
                    </span>
                    <span className="hw-go">{t.go}</span>
                  </Link>
                </li>
              ))}
            </ul>
          ) : (
            <Empty title="All done">Nothing needs your attention right now.</Empty>
          )}
          <p className="hw-card hw-sum">
            <Link className="hw-link" to="/contracts?tab=active">
              {overview.activeContracts} contracts in progress
            </Link>
          </p>
        </>
      )}
    </div>
  )
}
