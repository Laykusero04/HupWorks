// Report actions, contracts list, single user and overview counts. Fake Supabase only.
import { describe, it, beforeEach, afterEach, mock } from 'node:test'
import assert from 'node:assert/strict'
import { handleAdminRequest } from '../api/_lib/handleAdminRequest.ts'
import {
  ADMIN_ID, USER_ID, auditQueries, installFake, setEnv, writes,
  type Fake, type FakeConfig,
} from './support/fake-supabase.ts'

const REPORT_ID = '4d4d4d4d-dddd-4ddd-8ddd-4e5f6a7b8c9d'
const CLIENT_ID = '5e5e5e5e-eeee-4eee-8eee-5f6a7b8c9d0e'
let fake: Fake
const use = (cfg: FakeConfig = {}) => { fake = installFake(cfg) }

async function call(path: string, opts: { method?: string; body?: unknown; search?: string; token?: string | null } = {}) {
  const res = await handleAdminRequest({
    path,
    method: opts.method ?? 'GET',
    searchParams: new URLSearchParams(opts.search ?? ''),
    readBody: async () => opts.body ?? {},
    authorization: opts.token === null ? null : `Bearer ${opts.token ?? 'tok-admin'}`,
  })
  return { status: res.status, body: res.body as Record<string, any> }
}
const queries = (table: string) =>
  fake.events.filter((e) => e.kind === 'query' && e.table === table) as Extract<Fake['events'][number], { kind: 'query' }>[]

beforeEach(() => { setEnv(); mock.method(console, 'error', () => {}); use() })
afterEach(() => mock.restoreAll())

describe('new routes stay behind the admin gate', () => {
  for (const [method, path] of [['POST', 'report-update'], ['GET', 'contracts'], ['GET', 'user']]) {
    it(`${method} ${path}: 401 without a token, 403 for a non-admin, no writes`, async () => {
      assert.equal((await call(`/api/admin/${path}`, { method, token: null })).status, 401)
      assert.equal((await call(`/api/admin/${path}`, { method, token: 'tok-user' })).status, 403)
      assert.equal(writes(fake.events).length, 0)
    })
  }
})

describe('report-update', () => {
  const post = (body: unknown) => call('/api/admin/report-update', { method: 'POST', body })

  for (const status of ['resolved', 'dismissed', 'open']) {
    it(`sets status ${status} on that report only, and audits it`, async () => {
      use({ query: (r) => (r.table === 'user_reports' ? { data: { id: REPORT_ID }, error: null } : undefined) })
      assert.equal((await post({ id: REPORT_ID, status })).status, 200)
      const [upd] = queries('user_reports')
      assert.equal(upd.op, 'update')
      assert.deepEqual(upd.payload, { status })
      assert.deepEqual(upd.filters, [{ col: 'id', op: 'eq', value: REPORT_ID }])
      const [ins, fin] = auditQueries(fake.events)
      assert.deepEqual(ins.payload, {
        admin_id: ADMIN_ID, action: 'report-update', target: REPORT_ID, ip: null, status: 'pending', detail: { status },
      })
      assert.equal((fin.payload as { status: string }).status, 'success')
    })
  }

  it('rejects a bad id or status without changing a report', async () => {
    assert.equal((await post({ id: 'nope', status: 'resolved' })).status, 400)
    assert.equal((await post({ id: REPORT_ID, status: 'deleted' })).status, 400)
    assert.equal((await post({ id: REPORT_ID })).status, 400)
    assert.equal(writes(fake.events).length, 0)
  })

  it('unknown report -> 404, audited as failed', async () => {
    assert.equal((await post({ id: REPORT_ID, status: 'resolved' })).status, 404)
    assert.equal((auditQueries(fake.events)[1].payload as { status: string }).status, 'failed')
  })

  it('audit insert failure -> 500 and the report is not changed', async () => {
    use({ query: (r) => (r.table === 'admin_audit_log' ? { data: null, error: { message: 'x' } } : undefined) })
    assert.equal((await post({ id: REPORT_ID, status: 'resolved' })).status, 500)
    assert.equal(writes(fake.events).length, 0)
  })
})

describe('reports list', () => {
  it('asks for open reports by default and closed ones for "handled"', async () => {
    await call('/api/admin/reports')
    await call('/api/admin/reports', { search: 'status=handled' })
    assert.deepEqual(queries('user_reports').map((q) => q.filters[0].value), [['open', 'reviewing'], ['resolved', 'dismissed']])
  })
})

describe('verification reviews accept only known values', () => {
  for (const path of ['verification-review', 'employer-verification-review']) {
    it(path, async () => {
      const good = { userId: USER_ID, track: 'identity', decision: 'verified' }
      for (const bad of [{ decision: 'pending' }, { track: 'other' }, { userId: 'nope' }, { decision: 'rejected' }, { decision: 'rejected', rejectionReason: 5 }]) {
        const r = await call(`/api/admin/${path}`, { method: 'POST', body: { ...good, ...bad } })
        assert.equal(r.status, 400, JSON.stringify(bad))
      }
      assert.equal(writes(fake.events).length, 0)
    })
  }
})

describe('contracts', () => {
  const order = {
    id: REPORT_ID, status: 'completed', price: 120, client_id: CLIENT_ID, seller_id: USER_ID,
    job_offers: { price_basis: 'per_hour', job_posts: { title: 'Office cleaning' } },
  }
  it('returns the job title, price basis and both people, and never writes', async () => {
    use({
      query: (r) =>
        r.table === 'orders' ? { data: [order], error: null }
        : r.table === 'profiles' ? { data: [{ id: CLIENT_ID, name: 'E' }, { id: USER_ID, name: 'F' }], error: null }
        : undefined,
    })
    const r = await call('/api/admin/contracts')
    const row = r.body.rows[0]
    assert.deepEqual([row.title, row.price_basis, row.employer.name, row.freelancer.name], ['Office cleaning', 'per_hour', 'E', 'F'])
    assert.equal('job_offers' in row, false)
    assert.deepEqual(queries('orders')[0].filters, [
      { col: 'status', op: 'eq', value: 'completed' },
      { col: 'payment_received_at', op: 'is', value: null },
    ])
    assert.equal(writes(fake.events).length, 0)
  })
  it('a contract without a linked offer or profile still loads', async () => {
    use({ query: (r) => (r.table === 'orders' ? { data: [{ ...order, job_offers: null }], error: null } : undefined) })
    const row = (await call('/api/admin/contracts')).body.rows[0]
    assert.deepEqual([row.title, row.price_basis, row.employer], [null, null, null])
  })
  it('refuses an unknown status or a bad id', async () => {
    assert.equal((await call('/api/admin/contracts', { search: 'status=all' })).status, 400)
    assert.equal((await call('/api/admin/contracts', { search: 'id=1' })).status, 400)
    assert.equal(queries('orders').length, 0)
  })
})

describe('user and overview', () => {
  it('returns the profile with its blocked date', async () => {
    use({
      query: (r) => (r.table === 'profiles' ? { data: { id: USER_ID, name: 'F' }, error: null } : undefined),
      authAdmin: (k) => (k === 'getUserById' ? { data: { user: { banned_until: '2126-01-01T00:00:00Z' } }, error: null } : undefined),
    })
    const r = await call('/api/admin/user', { search: `id=${USER_ID}` })
    assert.equal(r.body.user.banned_until, '2126-01-01T00:00:00Z')
  })
  it('bad id -> 400, unknown user -> 404', async () => {
    use({ query: (r) => (r.table === 'profiles' ? { data: null, error: null } : undefined) })
    assert.equal((await call('/api/admin/user', { search: 'id=x' })).status, 400)
    assert.equal((await call('/api/admin/user', { search: `id=${USER_ID}` })).status, 404)
  })
  it('overview returns the five counts', async () => {
    use({
      query: (r) => {
        const status = r.filters.find((f) => f.col === 'status')?.value
        const n = r.table === 'profiles' ? 4 : r.table === 'user_reports' ? 2 : status === 'completed' ? 3 : status === 'cancellation_requested' ? 1 : 9
        return ['profiles', 'user_reports', 'orders'].includes(r.table) ? ({ count: n, error: null } as never) : undefined
      },
    })
    assert.deepEqual((await call('/api/admin/overview')).body, {
      ok: true, peopleWaiting: 4, openReports: 2, unpaidContracts: 3, cancelContracts: 1, activeContracts: 9,
    })
  })
})
