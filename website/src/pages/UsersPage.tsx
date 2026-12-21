import { useCallback, useEffect, useRef, useState } from 'react'
import { useAdminData } from '../components/AdminData'
import { LoadingState } from '../components/LoadingState'
import { PageHeader } from '../components/PageHeader'
import { StatusAlert } from '../components/StatusAlert'
import { UserDialog } from '../components/UserDialogs'
import { Empty, RefreshButton, SearchBox, Segments } from '../components/ui'
import { fetchUsers, type AdminUserRow } from '../lib/adminApi'
import { errorText, isBlocked, roleLabel } from '../lib/format'

type RoleFilter = 'all' | 'seller' | 'client' | 'incomplete'

function attention(row: AdminUserRow): [string, string] | null {
  if (isBlocked(row.auth?.banned_until)) return ['Blocked', 'hw-no']
  const checks = [row.profile_photo_status, row.verification_status]
  if (checks.includes('pending')) return ['Waiting for check', 'hw-wait']
  if (checks.includes('rejected')) return ['Rejected', 'hw-no']
  if (row.role === 'seller' && !row.seller_onboarding_completed) return ['Sign-up not finished', '']
  return null
}

export function UsersPage() {
  const { flush } = useAdminData()
  const [rows, setRows] = useState<AdminUserRow[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState<string | null>(null)
  const [query, setQuery] = useState('')
  const [role, setRole] = useState<RoleFilter>('all')
  const [openId, setOpenId] = useState<string | null>(null)
  const request = useRef(0)

  const load = useCallback(async () => {
    const mine = ++request.current
    setLoading(true)
    setError(null)
    try {
      await flush()
      const res = await fetchUsers(role, query)
      if (mine === request.current) setRows(res.rows)
    } catch (err) {
      if (mine === request.current) {
        setRows([])
        setError(errorText(err))
      }
    } finally {
      if (mine === request.current) setLoading(false)
    }
  }, [role, query, flush])

  useEffect(() => {
    const t = window.setTimeout(() => void load(), query ? 250 : 0)
    return () => window.clearTimeout(t)
  }, [load, query])

  return (
    <div>
      <PageHeader
        title="Users"
        subtitle="Everyone who has an account. Newest first."
        actions={<RefreshButton onClick={() => void load()} busy={loading} />}
      />
      <div className="hw-bar">
        <Segments<RoleFilter>
          label="Type of user"
          value={role}
          options={[
            ['all', 'Everyone'],
            ['seller', 'Freelancers'],
            ['client', 'Employers'],
            ['incomplete', 'Sign-up not finished'],
          ]}
          onChange={setRole}
        />
        <SearchBox label="Search name, email or phone" value={query} onChange={setQuery} />
      </div>
      {error && <StatusAlert title="Couldn’t load the users">{error}</StatusAlert>}
      {loading && rows.length === 0 && <LoadingState />}
      {!loading && !error && rows.length === 0 && (
        <Empty title={query ? 'No one matches your search' : 'No users here'}>
          {query ? 'Try another name.' : null}
        </Empty>
      )}
      {!query && rows.length >= 300 && (
        <p className="hw-mute mb-2">Only the newest 300 users are shown and searched.</p>
      )}
      {rows.length > 0 && (
        <div className="hw-card" aria-busy={loading}>
          <table className="hw-table">
            <thead>
              <tr>
                <th>Name</th>
                <th>Type</th>
                <th>City</th>
                <th>Needs attention</th>
                <th>
                  <span className="visually-hidden">Open</span>
                </th>
              </tr>
            </thead>
            <tbody>
              {rows.map((row) => {
                const note = attention(row)
                const name = row.name || row.email || 'No name'
                return (
                  <tr key={row.id}>
                    <td>
                      <b>{name}</b>
                      <div className="hw-mute hw-sm">{row.company_name || row.seller?.job_title || row.email}</div>
                    </td>
                    <td data-label="Type">{roleLabel(row.role)}</td>
                    <td data-label="City">{row.city || 'Not given'}</td>
                    <td data-label="Needs attention">
                      {note ? <span className={`hw-tag ${note[1]}`}>{note[0]}</span> : <span className="hw-mute">No</span>}
                    </td>
                    <td className="hw-right">
                      <button
                        type="button"
                        className="hw-btn"
                        aria-label={`Open ${name}`}
                        onClick={() => setOpenId(row.id)}
                      >
                        Open
                      </button>
                    </td>
                  </tr>
                )
              })}
            </tbody>
          </table>
        </div>
      )}
      {openId && (
        <UserDialog key={openId} id={openId} onClose={() => setOpenId(null)} onChanged={() => void load()} />
      )}
    </div>
  )
}
