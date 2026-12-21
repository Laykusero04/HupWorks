import { useEffect, useState } from 'react'
import { Modal } from 'react-bootstrap'
import { Link } from 'react-router-dom'
import {
  deleteUser,
  fetchContract,
  fetchUser,
  setUserBlocked,
  type AdminUserDetail,
  type ContractPerson,
  type ContractRow,
} from '../lib/adminApi'
import { ago, dateLabel, errorText, isBlocked, money, roleLabel } from '../lib/format'
import { useAdminData } from './AdminData'
import { StatusAlert } from './StatusAlert'
import { Facts, StatusTag } from './ui'

function checkStatus(raw: string | null) {
  return raw === 'pending' || raw === 'verified' || raw === 'rejected' ? raw : 'none'
}

/** Confirms, then blocks or unblocks. Used from Reports and from the user dialog. */
export function BlockDialog({
  user,
  blocked,
  onClose,
  onDone,
}: {
  user: { id: string; name: string }
  blocked: boolean
  onClose: () => void
  onDone: () => void
}) {
  const { notify } = useAdminData()
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState<string | null>(null)

  async function save() {
    setBusy(true)
    setError(null)
    try {
      await setUserBlocked(user.id, !blocked)
      notify(`${user.name} is ${blocked ? 'unblocked' : 'blocked'}`)
      onDone()
    } catch (err) {
      setError(errorText(err))
      setBusy(false)
    }
  }

  return (
    <Modal show centered onHide={onClose} aria-labelledby="block-title">
      <Modal.Body className="hw-dialog">
        <h2 id="block-title">
          {blocked ? 'Unblock' : 'Block'} {user.name}?
        </h2>
        <p>
          {blocked
            ? 'They will be able to sign in again.'
            : 'They won’t be able to sign in again. If they are using the app right now, it can keep working for a short time. Their open jobs and contracts stay as they are, and you can unblock them later.'}
        </p>
        {error && <StatusAlert title="Not saved">{error}</StatusAlert>}
        <div className="hw-acts hw-end">
          <button type="button" className="hw-btn" onClick={onClose} disabled={busy}>
            Cancel
          </button>
          <button
            type="button"
            className={`hw-btn ${blocked ? 'hw-primary' : 'hw-danger'}`}
            onClick={() => void save()}
            disabled={busy}
          >
            {busy ? 'Saving…' : blocked ? 'Unblock' : 'Block'}
          </button>
        </div>
      </Modal.Body>
    </Modal>
  )
}

function DeleteDialog({
  user,
  onClose,
  onDone,
}: {
  user: { id: string; name: string }
  onClose: () => void
  onDone: () => void
}) {
  const { notify, refreshOverview } = useAdminData()
  const [busy, setBusy] = useState(false)
  const [sure, setSure] = useState(false)
  const [error, setError] = useState<string | null>(null)

  async function remove() {
    setBusy(true)
    setError(null)
    try {
      await deleteUser(user.id)
      notify(`${user.name}’s account is deleted`)
      void refreshOverview()
      onDone()
    } catch (err) {
      setError(errorText(err))
      setBusy(false)
    }
  }

  return (
    <Modal show centered onHide={busy ? undefined : onClose} aria-labelledby="delete-title">
      <Modal.Body className="hw-dialog">
        <h2 id="delete-title">Delete {user.name}’s account?</h2>
        <p>
          This cancels their open contracts and removes their profile. You can’t undo this. To only stop them signing in, block them instead.
        </p>
        <label className="hw-option">
          <input type="checkbox" checked={sure} onChange={(e) => setSure(e.target.checked)} />I
          understand this is permanent
        </label>
        {error && <StatusAlert title="Not deleted">{error}</StatusAlert>}
        <div className="hw-acts hw-end">
          <button type="button" className="hw-btn" onClick={onClose} disabled={busy}>
            Cancel
          </button>
          <button
            type="button"
            className="hw-btn hw-danger"
            onClick={() => void remove()}
            disabled={busy || !sure}
          >
            {busy ? 'Deleting…' : 'Delete account'}
          </button>
        </div>
      </Modal.Body>
    </Modal>
  )
}

export function UserDialog({
  id,
  onClose,
  onChanged,
}: {
  id: string
  onClose: () => void
  onChanged: () => void
}) {
  const [user, setUser] = useState<AdminUserDetail | null>(null)
  const [error, setError] = useState<string | null>(null)
  const [step, setStep] = useState<'view' | 'block' | 'delete'>('view')

  useEffect(() => {
    let active = true
    fetchUser(id)
      .then((u) => active && setUser(u))
      .catch((err) => active && setError(errorText(err)))
    return () => {
      active = false
    }
  }, [id])

  const name = user?.name || user?.email || 'this user'
  const blocked = isBlocked(user?.banned_until)
  const done = () => {
    onChanged()
    onClose()
  }

  if (user && step === 'block') {
    return (
      <BlockDialog user={{ id, name }} blocked={blocked} onClose={() => setStep('view')} onDone={done} />
    )
  }
  if (user && step === 'delete') {
    return <DeleteDialog user={{ id, name }} onClose={() => setStep('view')} onDone={done} />
  }

  const photo = checkStatus(user?.profile_photo_status ?? null)
  const doc = checkStatus(user?.verification_status ?? null)
  const tab = [photo, doc].includes('pending')
    ? 'pending'
    : [photo, doc].includes('rejected')
      ? 'rejected'
      : 'verified'
  const canSee = doc !== 'none' || photo === 'pending' || photo === 'rejected'

  return (
    <Modal show centered onHide={onClose} aria-labelledby="user-title">
      <Modal.Body className="hw-dialog">
        <h2 id="user-title">{user ? name : error ? 'Couldn’t open this user' : 'Loading…'}</h2>
        {error && <StatusAlert>{error}</StatusAlert>}
        {user && (
          <>
            <p className="hw-mute">
              {[roleLabel(user.role), user.company_name, user.city, user.country]
                .filter(Boolean)
                .join(', ')}{' '}
              {blocked && <span className="hw-tag hw-no">Blocked</span>}
            </p>
            <Facts
              items={[
                ['Email', user.email || 'Not given'],
                ['Phone', user.phone || 'Not given'],
                ['Profile photo', <StatusTag key="p" status={photo} />],
                [user.role === 'client' ? 'ID or company document' : 'Face + ID', <StatusTag key="d" status={doc} />],
                ['Joined', dateLabel(user.created_at) || 'Unknown'],
                ['Last sign-in', ago(user.last_sign_in_at) || 'Never'],
                ['Email confirmed', user.email_confirmed_at ? 'Yes' : 'No'],
                ['Rating', user.rating ? String(user.rating) : 'No reviews yet'],
                ...(user.role === 'seller'
                  ? ([['Sign-up steps', user.seller_onboarding_completed ? 'Finished' : 'Not finished']] as [string, string][])
                  : []),
                ['User ID', <code key="i">{user.id}</code>],
              ]}
            />
            {user.bio && <Facts items={[['About', user.bio]]} />}
            {canSee && (
              <Link className="hw-link" to={`/people?tab=${tab}&user=${user.id}`} onClick={onClose}>
                See photo and ID
              </Link>
            )}
          </>
        )}
        <div className="hw-acts hw-end">
          {user && (
            <button type="button" className="hw-link hw-link-danger me-auto" onClick={() => setStep('delete')}>
              Delete account
            </button>
          )}
          {user && (
            <button
              type="button"
              className={`hw-btn ${blocked ? '' : 'hw-bad'}`}
              onClick={() => setStep('block')}
            >
              {blocked ? 'Unblock' : 'Block'}
            </button>
          )}
          <button type="button" className="hw-btn hw-primary" onClick={onClose}>
            Close
          </button>
        </div>
      </Modal.Body>
    </Modal>
  )
}

const CANCEL_REASON: Record<string, string> = {
  schedule_conflict: 'The schedule doesn’t work',
  scope_mismatch: 'The work is different from what was agreed',
  site_or_safety: 'Problem with the workplace or safety',
  personal_emergency: 'Personal emergency',
  client_issue: 'Problem with the employer',
  other: 'Other reason',
}

export function contractStatus(c: ContractRow): [string, string] {
  switch (c.status) {
    case 'completed':
      return c.payment_received_at ? ['Finished and paid', 'hw-ok'] : ['Finished, payment not confirmed', 'hw-wait']
    case 'cancellation_requested':
      return ['Wants to cancel', 'hw-wait']
    case 'delivered':
      return ['Work done, waiting for the employer', 'hw-ok']
    case 'active':
      return ['In progress', 'hw-ok']
    case 'cancelled':
      return ['Cancelled', '']
    default:
      return ['Not started', '']
  }
}

function Contact({ person }: { person: ContractPerson | null }) {
  if (!person) return <>Unknown</>
  return (
    <>
      <b>{person.name || 'No name'}</b>
      <br />
      {person.phone || 'No phone number'}
      <br />
      {person.email}
    </>
  )
}

/** Pass a loaded contract, or an id to load one. */
export function ContractDialog({
  contract,
  id,
  onClose,
}: {
  contract?: ContractRow
  id?: string
  onClose: () => void
}) {
  const [loaded, setLoaded] = useState<ContractRow | null>(contract ?? null)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    if (contract || !id) return
    let active = true
    fetchContract(id)
      .then((c) => active && setLoaded(c))
      .catch((err) => active && setError(errorText(err)))
    return () => {
      active = false
    }
  }, [contract, id])

  const c = loaded
  const [label, tone] = c ? contractStatus(c) : ['', '']
  const asker =
    c?.cancellation_requested_by === c?.client_id ? c?.employer?.name || 'The employer' : c?.freelancer?.name || 'The freelancer'

  return (
    <Modal show centered onHide={onClose} aria-labelledby="contract-title">
      <Modal.Body className="hw-dialog">
        <h2 id="contract-title">
          {c ? c.title || 'Contract without a job title' : error ? 'Couldn’t open this contract' : 'Loading…'}
        </h2>
        {error && <StatusAlert>{error}</StatusAlert>}
        {c && (
          <>
            <p>
              <span className={`hw-tag ${tone}`}>{label}</span>
            </p>
            <Facts
              items={[
                ['Employer', <Contact key="e" person={c.employer} />],
                ['Freelancer', <Contact key="f" person={c.freelancer} />],
                ['Price', money(c.price, c.price_basis)],
                ['Started', dateLabel(c.created_at) || 'Unknown'],
                ...(c.completed_at ? ([['Finished', dateLabel(c.completed_at)]] as [string, string][]) : []),
                ...(c.status === 'cancellation_requested'
                  ? ([
                      ['Asked to cancel', `${asker}, ${ago(c.cancellation_requested_at)}`],
                      ['Reason', CANCEL_REASON[c.cancellation_reason_code ?? ''] ?? 'Not given'],
                    ] as [string, string][])
                  : []),
              ]}
            />
            <p className="hw-mute">
              You can only view contracts here. The employer and freelancer change them in the app.
            </p>
          </>
        )}
        <div className="hw-acts hw-end">
          <button type="button" className="hw-btn hw-primary" onClick={onClose}>
            Close
          </button>
        </div>
      </Modal.Body>
    </Modal>
  )
}
