// Pure logic behind the admin pages: Undo holding, queue tabs, wording.
import { describe, it, mock } from 'node:test'
import assert from 'node:assert/strict'
import { createHolder } from '../src/lib/heldAction.ts'
import { ago, isBlocked, money, roleLabel } from '../src/lib/format.ts'
import { automaticAdvice, contractStatus, isAutomatic } from '../src/lib/reports.ts'
import { byWait, fromEmployer, fromFreelancer, personTab } from '../src/lib/people.ts'

function setup() {
  const log: string[] = []
  const holder = createHolder({
    delayMs: 7000,
    onHeld: () => {},
    onSaved: () => log.push('saved'),
    onError: () => log.push('error'),
  })
  const action = (n: string, fail = false) => ({
    commit: async () => { log.push(`send ${n}`); if (fail) throw new Error('x') },
    revert: () => log.push(`revert ${n}`),
  })
  return { log, holder, action }
}

describe('held decisions', () => {
  it('Undo sends nothing, ever', async () => {
    mock.timers.enable({ apis: ['setTimeout'] })
    try {
      const { log, holder, action } = setup()
      holder.hold(action('a'))
      mock.timers.tick(6999)
      holder.undo()
      mock.timers.tick(60_000)
      await holder.flush()
      assert.deepEqual(log, ['revert a'])
    } finally { mock.timers.reset() }
  })
  it('sends once after the delay', async () => {
    mock.timers.enable({ apis: ['setTimeout'] })
    try {
      const { log, holder, action } = setup()
      holder.hold(action('a'))
      mock.timers.tick(7000)
      await holder.flush()
      assert.deepEqual(log, ['send a', 'saved'])
    } finally { mock.timers.reset() }
  })
  it('a second decision sends the first; Undo only cancels the second', async () => {
    const { log, holder, action } = setup()
    holder.hold(action('a'))
    holder.hold(action('b'))
    holder.undo()
    await holder.flush()
    assert.deepEqual(log.sort(), ['revert b', 'saved', 'send a'])
  })
  it('a failed save puts the old state back and reports it', async () => {
    const { log, holder, action } = setup()
    holder.hold(action('a', true))
    await holder.flush()
    assert.deepEqual(log, ['send a', 'revert a', 'error'])
  })
})

const profile = (photo: string | null, doc: string | null) =>
  ({ id: 'u', name: 'N', email: 'n@example.invalid', phone: null, city: 'Utrecht', profile_photo_status: photo, verification_status: doc }) as never
const freelancer = (photo: string | null, doc: string | null, submitted_at: string | null = null) =>
  fromFreelancer({ user_id: 'u', status: null, submitted_at, rejection_reason: null, selfieUrl: null, profile: profile(photo, doc), seller: null, privateDetails: null } as never)

describe('people queue', () => {
  it('tab: waiting beats rejected, rejected beats accepted, a missing photo does not block', () => {
    assert.equal(personTab(freelancer('rejected', 'pending')), 'pending')
    assert.equal(personTab(freelancer('verified', 'rejected')), 'rejected')
    assert.equal(personTab(freelancer('unverified', 'verified')), 'verified')
    assert.equal(personTab(freelancer(null, 'verified')), 'verified')
  })
  it('longest wait first, no date last', () => {
    const rows = [freelancer('pending', null), freelancer('pending', 'pending', '2026-12-10'), freelancer('pending', 'pending', '2026-12-01')]
    assert.deepEqual(rows.sort(byWait).map((r) => r.submittedAt), ['2026-12-01', '2026-12-10', null])
  })
  it('names the employer document by its type', () => {
    const e = (verify_type: string | null) =>
      fromEmployer({ user_id: 'u', verify_type, status: 'pending', submitted_at: null, docUrl: null, profile: profile('verified', 'pending') } as never).checks.identity.name
    assert.deepEqual([e('company'), e('personal_id'), e(null)], ['Company document', 'Personal ID', 'ID or company document'])
  })
})

describe('wording', () => {
  it('uses the app terms', () => {
    assert.deepEqual([roleLabel('client'), roleLabel('seller')], ['Employer', 'Freelancer'])
  })
  it('money and time', () => {
    assert.equal(money(15.5, 'per_hour'), '€15.50 per hour')
    assert.equal(money(120, 'fixed'), '€120')
    const now = Date.parse('2026-12-21T12:00:00Z')
    assert.equal(ago('2026-12-20T11:00:00Z', now), '1 day ago')
    assert.equal(ago('2026-12-21T10:00:00Z', now), '2 hours ago')
    assert.equal(ago(null, now), '')
  })
  it('blocked only while the date is in the future', () => {
    assert.equal(isBlocked('2126-01-01T00:00:00Z'), true)
    assert.equal(isBlocked('2020-01-01T00:00:00Z'), false)
  })
})

describe('automatic reports (sent by the app when someone blocks a user)', () => {
  const reason = 'Payment or contract dispute'
  const text = (who: string) =>
    `Blocked ${who} while an open or unpaid job may still exist. Please review payment status.`
  it('recognises both app texts, with and without a name', () => {
    assert.equal(isAutomatic({ reason, details: text('Demo Dina') }), true)
    assert.equal(isAutomatic({ reason, details: text('user') }), true)
  })
  it('leaves reports people wrote alone', () => {
    assert.equal(isAutomatic({ reason, details: 'I was not paid.' }), false)
    assert.equal(isAutomatic({ reason, details: `${text('Demo Dina')} He also shouted at me.` }), false)
    assert.equal(isAutomatic({ reason: 'Spam or scam', details: text('Demo Dina') }), false)
    assert.equal(isAutomatic({ reason, details: null }), false)
  })
  it('status and advice follow the contract as it is now', () => {
    const c = (status: string, paid = false) => ({ status, payment_received_at: paid ? '2026-12-01' : null })
    assert.equal(contractStatus(c('completed', true))[0], 'Finished and paid')
    assert.match(automaticAdvice(c('completed', true)), /finished and paid/)
    assert.match(automaticAdvice(c('completed')), /whether the job was paid/)
    assert.match(automaticAdvice(c('cancelled')), /cancelled/)
    assert.match(automaticAdvice(c('active')), /still open/)
    assert.match(automaticAdvice(null), /No contract is linked/)
  })
})
