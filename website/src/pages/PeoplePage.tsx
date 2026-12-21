import { useCallback, useEffect, useMemo, useRef, useState, type FormEvent } from 'react'
import { Modal } from 'react-bootstrap'
import { useSearchParams } from 'react-router-dom'
import { useAdminData } from '../components/AdminData'
import { LoadingState } from '../components/LoadingState'
import { PageHeader } from '../components/PageHeader'
import { StatusAlert } from '../components/StatusAlert'
import { Empty, Facts, RefreshButton, SearchBox, Segments, StatusTag } from '../components/ui'
import {
  fetchEmployerVerifications,
  fetchVerifications,
  reviewEmployerVerification,
  reviewVerification,
  type ReviewTrack,
} from '../lib/adminApi'
import { ago, errorText, roleLabel } from '../lib/format'
import {
  byWait,
  fromEmployer,
  fromFreelancer,
  personTab,
  type Check,
  type PeopleTab,
  type Person,
} from '../lib/people'

const SERVER_LIMIT = 200

const REASONS: Record<ReviewTrack, string[]> = {
  profile: [
    'The face is not clear',
    'The photo shows someone else or no person',
    'The photo is not suitable',
  ],
  identity: [
    'The document is too blurry to read',
    'The name does not match the profile',
    'The document has expired',
  ],
}

export function PeoplePage() {
  const { hold, flush } = useAdminData()
  const [params, setParams] = useSearchParams()
  const raw = params.get('tab')
  const tab: PeopleTab = raw === 'verified' || raw === 'rejected' ? raw : 'pending'
  const selectedId = params.get('user')

  const [people, setPeople] = useState<Person[]>([])
  const [cut, setCut] = useState(false)
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState<string | null>(null)
  const [role, setRole] = useState<'all' | Person['role']>('all')
  const [query, setQuery] = useState('')
  const [rejecting, setRejecting] = useState<{ person: Person; track: ReviewTrack } | null>(null)
  const [zoom, setZoom] = useState<{ title: string; url: string } | null>(null)
  const request = useRef(0)

  const load = useCallback(async () => {
    const mine = ++request.current
    setLoading(true)
    setError(null)
    try {
      await flush()
      const [freelancers, employers] = await Promise.all([
        fetchVerifications(tab),
        fetchEmployerVerifications(tab),
      ])
      if (mine !== request.current) return
      // Filtered here, not on every change: someone you just decided on stays
      // on screen, so a double-click can never land on the next person.
      setPeople(
        [...freelancers.rows.map(fromFreelancer), ...employers.rows.map(fromEmployer)]
          .filter((p) => personTab(p) === tab)
          .sort(byWait),
      )
      setCut(Math.max(freelancers.rows.length, employers.rows.length) >= SERVER_LIMIT)
    } catch (err) {
      if (mine === request.current) {
        setPeople([])
        setError(errorText(err))
      }
    } finally {
      if (mine === request.current) setLoading(false)
    }
  }, [tab, flush])

  useEffect(() => {
    void load()
  }, [load])

  const shown = useMemo(() => {
    const q = query.trim().toLowerCase()
    return people
      .filter((p) => role === 'all' || p.role === role)
      .filter((p) => !q || [p.name, p.subtitle, ...p.facts.map((f) => f[1])].join(' ').toLowerCase().includes(q))
  }, [people, role, query])

  const selected = shown.find((p) => p.id === selectedId) ?? shown[0]
  const picked = Boolean(selected) && selected.id === selectedId
  const done = Boolean(selected) && personTab(selected) !== tab
  const next = shown.find((p) => p.id !== selected?.id && personTab(p) === tab)

  function select(id: string | null) {
    setParams(
      (prev) => {
        const next = new URLSearchParams(prev)
        if (id) next.set('user', id)
        else next.delete('user')
        return next
      },
      { replace: true },
    )
  }

  function decide(person: Person, track: ReviewTrack, decision: 'verified' | 'rejected', reason?: string) {
    const before = person.checks[track]
    const set = (check: Check) =>
      setPeople((prev) =>
        prev.map((p) => (p.id === person.id ? { ...p, checks: { ...p.checks, [track]: check } } : p)),
      )
    const review = person.role === 'client' ? reviewEmployerVerification : reviewVerification
    hold(`${before.name} ${decision === 'verified' ? 'accepted' : 'rejected'} for ${person.name}`, {
      commit: () => review({ userId: person.id, track, decision, rejectionReason: reason }),
      revert: () => set(before),
    })
    set({ ...before, status: decision, reason: reason ?? null })
    select(person.id)
  }

  const who = role === 'all' ? '' : `${roleLabel(role).toLowerCase()}s `

  return (
    <div>
      <PageHeader
        title="Check people"
        subtitle="Look at the photo and the ID, then accept or reject each one."
        actions={<RefreshButton onClick={() => void load()} busy={loading} />}
      />
      <div className={`hw-bar${picked ? ' hw-hide-sm' : ''}`}>
        <Segments
          label="Status"
          value={tab}
          options={[
            ['pending', 'Waiting'],
            ['verified', 'Accepted'],
            ['rejected', 'Rejected'],
          ]}
          onChange={(next) => setParams({ tab: next }, { replace: true })}
        />
        <Segments
          label="Type of user"
          value={role}
          options={[
            ['all', 'Everyone'],
            ['seller', 'Freelancers'],
            ['client', 'Employers'],
          ]}
          onChange={setRole}
        />
        <SearchBox label="Search name, email or company" value={query} onChange={setQuery} />
      </div>

      {error && <StatusAlert title="Couldn’t load the list">{error}</StatusAlert>}
      {cut && !loading && (
        <p className="hw-mute mb-2">Only the first {SERVER_LIMIT} freelancers and employers are shown.</p>
      )}
      {loading && <LoadingState />}
      {!loading && !error && !selected && (
        <Empty title={query ? 'No one matches your search' : tab === 'pending' ? 'Everyone is checked' : `No ${who || 'people '}here`}>
          {query ? 'Try another name.' : tab === 'pending' ? 'New people will show up here.' : null}
        </Empty>
      )}
      {!loading && selected && (
        <div className={`hw-split${picked ? ' hw-show' : ''}`}>
          <div className="hw-card hw-list">
            {shown.map((p) => (
              <button
                key={p.id}
                type="button"
                aria-current={p.id === selected.id ? 'true' : undefined}
                onClick={() => select(p.id)}
              >
                <span className="hw-row">
                  <b>{p.name}</b>
                  {personTab(p) === tab ? (
                    <span className="hw-mute hw-sm">{ago(p.submittedAt)}</span>
                  ) : (
                    <span className="hw-tag">Done</span>
                  )}
                </span>
                <span className="hw-mute hw-sm">{p.subtitle}</span>
              </button>
            ))}
          </div>
          <article className="hw-card hw-detail" aria-label={selected.name}>
            <button type="button" className="hw-link hw-back" onClick={() => select(null)}>
              Back to list
            </button>
            <div className="hw-between">
              <div>
                <h2>{selected.name}</h2>
                <p className="hw-mute">{selected.subtitle}</p>
              </div>
              {selected.submittedAt && <p className="hw-mute hw-sm">Sent {ago(selected.submittedAt)}</p>}
            </div>
            {selected.role === 'client' && selected.checks.identity.status === 'pending' && (
              <p className="hw-box hw-ok">New employers can’t post jobs until you accept their document.</p>
            )}
            <div className="hw-docs">
              {(['profile', 'identity'] as const).map((track) => (
                <CheckCard
                  key={`${selected.id}-${track}-${selected.checks[track].status}`}
                  check={selected.checks[track]}
                  owner={selected.name}
                  onZoom={(url) => setZoom({ url, title: `${selected.checks[track].name}, ${selected.name}` })}
                  onAccept={() => decide(selected, track, 'verified')}
                  onReject={() => setRejecting({ person: selected, track })}
                />
              ))}
            </div>
            <Facts items={selected.facts} />
            {done && (
              <div className="hw-acts">
                <button
                  type="button"
                  className="hw-btn"
                  onClick={() => {
                    select(next?.id ?? null)
                    if (!next) void load()
                    window.scrollTo(0, 0)
                  }}
                >
                  {next ? 'Next person' : 'Back to the list'}
                </button>
              </div>
            )}
          </article>
        </div>
      )}

      {rejecting && (
        <RejectDialog
          person={rejecting.person}
          track={rejecting.track}
          onClose={() => setRejecting(null)}
          onReject={(reason) => {
            decide(rejecting.person, rejecting.track, 'rejected', reason)
            setRejecting(null)
          }}
        />
      )}
      <Modal show={zoom !== null} onHide={() => setZoom(null)} size="lg" centered aria-labelledby="zoom-title">
        <Modal.Header closeButton>
          <Modal.Title id="zoom-title" as="h2" className="h5">
            {zoom?.title}
          </Modal.Title>
        </Modal.Header>
        <Modal.Body className="text-center">
          {zoom && <img src={zoom.url} alt={zoom.title} className="lightbox-img" />}
        </Modal.Body>
        <Modal.Footer>
          <a className="hw-btn" href={zoom?.url} target="_blank" rel="noreferrer">
            Open full size
          </a>
        </Modal.Footer>
      </Modal>
    </div>
  )
}

function CheckCard({
  check,
  owner,
  onZoom,
  onAccept,
  onReject,
}: {
  check: Check
  owner: string
  onZoom: (url: string) => void
  onAccept: () => void
  onReject: () => void
}) {
  const [broken, setBroken] = useState(false)
  const [loaded, setLoaded] = useState(false)
  const [changing, setChanging] = useState(false)
  const visible = Boolean(check.url) && !broken
  const deciding = check.status === 'pending' || changing

  return (
    <section className="hw-doc" aria-label={check.name}>
      <div className="hw-between">
        <h3>{check.name}</h3>
        <StatusTag status={check.status} />
      </div>
      {visible ? (
        <button
          type="button"
          className="hw-pic"
          aria-label={`Enlarge ${check.name}, ${owner}`}
          onClick={() => onZoom(check.url!)}
        >
          <img src={check.url!} alt="" onLoad={() => setLoaded(true)} onError={() => setBroken(true)} />
        </button>
      ) : (
        <div className="hw-pic hw-pic-none">
          {broken ? 'The picture didn’t load. Press Refresh.' : 'Nothing added'}
        </div>
      )}
      {check.reason && (check.status === 'rejected' || check.status === 'pending') && (
        <p className={`hw-box ${check.status === 'rejected' ? 'hw-no' : 'hw-wait'}`}>
          <b>{check.status === 'rejected' ? 'Why it was rejected:' : 'Rejected before:'}</b> {check.reason}
        </p>
      )}
      {deciding && (
        <div className="hw-acts">
          {check.status !== 'rejected' && (
            <button type="button" className="hw-btn hw-bad" onClick={onReject}>
              Reject
            </button>
          )}
          {check.status !== 'verified' && (
            <button type="button" className="hw-btn hw-primary" onClick={onAccept} disabled={!visible || !loaded}>
              Accept
            </button>
          )}
          {changing && (
            <button type="button" className="hw-btn" onClick={() => setChanging(false)}>
              Cancel
            </button>
          )}
        </div>
      )}
      {!deciding && check.status !== 'none' && (
        <div className="hw-acts">
          <button type="button" className="hw-link" onClick={() => setChanging(true)}>
            Change decision
          </button>
        </div>
      )}
    </section>
  )
}

function RejectDialog({
  person,
  track,
  onClose,
  onReject,
}: {
  person: Person
  track: ReviewTrack
  onClose: () => void
  onReject: (reason: string) => void
}) {
  const [choice, setChoice] = useState('')
  const [text, setText] = useState('')
  const [error, setError] = useState('')
  const check = person.checks[track]

  function submit(e: FormEvent) {
    e.preventDefault()
    const reason = choice === 'other' ? text.trim() : choice
    if (!reason) {
      setError(choice ? 'Write the reason first.' : 'Pick a reason first.')
      return
    }
    onReject(reason)
  }

  return (
    <Modal show centered onHide={onClose} aria-labelledby="reject-title">
      <Modal.Body className="hw-dialog">
        <form onSubmit={submit}>
          <h2 id="reject-title">Reject {track === 'profile' ? 'the photo' : 'the document'}?</h2>
          <p className="hw-mute">
            Pick a reason. {person.name} will see it in the app, so they know what to fix.
          </p>
          {person.role === 'client' && track === 'identity' && check.status === 'verified' && (
            <p className="hw-box hw-wait">
              You accepted this employer before, so they can still post jobs. To stop that, block them
              in Users.
            </p>
          )}
          <fieldset>
            <legend className="visually-hidden">Reason</legend>
            {[...REASONS[track], 'other'].map((r) => (
              <label key={r} className="hw-option">
                <input
                  type="radio"
                  name="reason"
                  checked={choice === r}
                  onChange={() => {
                    setChoice(r)
                    setError('')
                  }}
                />
                {r === 'other' ? 'Another reason' : r}
              </label>
            ))}
          </fieldset>
          {choice === 'other' && (
            <label className="hw-field">
              Write the reason
              <textarea rows={2} maxLength={300} value={text} onChange={(e) => setText(e.target.value)} />
            </label>
          )}
          {error && (
            <p className="hw-error" role="alert">
              {error}
            </p>
          )}
          <div className="hw-acts hw-end">
            <button type="button" className="hw-btn" onClick={onClose}>
              Cancel
            </button>
            <button type="submit" className="hw-btn hw-danger">
              Reject
            </button>
          </div>
        </form>
      </Modal.Body>
    </Modal>
  )
}
