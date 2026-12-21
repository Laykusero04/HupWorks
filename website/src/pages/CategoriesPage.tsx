import { useCallback, useEffect, useMemo, useState, type FormEvent } from 'react'
import { Modal } from 'react-bootstrap'
import { useAdminData } from '../components/AdminData'
import { LoadingState } from '../components/LoadingState'
import { PageHeader } from '../components/PageHeader'
import { StatusAlert } from '../components/StatusAlert'
import { Empty, RefreshButton, SearchBox, Segments } from '../components/ui'
import { fetchCategories, updateCategory, type CategoryRow } from '../lib/adminApi'
import { errorText } from '../lib/format'

const LOCALES = [
  ['en', 'English'],
  ['nl', 'Dutch'],
  ['bn', 'Bengali'],
] as const

type Filter = 'all' | 'missing' | 'custom'

const nameIn = (row: CategoryRow, code: string) =>
  row.name_i18n?.[code]?.trim() || (code === 'en' ? row.name : '')
const missing = (row: CategoryRow) =>
  LOCALES.filter(([code]) => !nameIn(row, code)).map(([, label]) => label)

export function CategoriesPage() {
  const { flush, notify } = useAdminData()
  const [rows, setRows] = useState<CategoryRow[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState<string | null>(null)
  const [query, setQuery] = useState('')
  const [filter, setFilter] = useState<Filter>('all')
  const [editing, setEditing] = useState<CategoryRow | null>(null)

  const load = useCallback(async () => {
    setLoading(true)
    setError(null)
    try {
      await flush()
      setRows((await fetchCategories()).rows)
    } catch (err) {
      setError(errorText(err))
    } finally {
      setLoading(false)
    }
  }, [flush])

  useEffect(() => {
    void load()
  }, [load])

  const shown = useMemo(() => {
    const q = query.trim().toLowerCase()
    return rows.filter((row) => {
      if (filter === 'missing' && !missing(row).length) return false
      if (filter === 'custom' && !row.is_custom) return false
      return !q || [row.name, ...Object.values(row.name_i18n ?? {})].join(' ').toLowerCase().includes(q)
    })
  }, [rows, query, filter])

  return (
    <div>
      <PageHeader
        title="Categories"
        subtitle="The kinds of work people can choose in the app."
        actions={<RefreshButton onClick={() => void load()} busy={loading} />}
      />
      <div className="hw-bar">
        <Segments<Filter>
          label="Show"
          value={filter}
          options={[
            ['all', 'All'],
            ['missing', 'Translation missing'],
            ['custom', 'Added by users'],
          ]}
          onChange={setFilter}
        />
        <SearchBox label="Search categories" value={query} onChange={setQuery} />
      </div>
      {error && <StatusAlert title="Couldn’t load the categories">{error}</StatusAlert>}
      {loading && <LoadingState />}
      {!loading && !error && shown.length === 0 && <Empty title="No categories here" />}
      {!loading && shown.length > 0 && (
        <div className="hw-card">
          <table className="hw-table">
            <thead>
              <tr>
                <th>Category</th>
                <th>Translations</th>
                <th>
                  <span className="visually-hidden">Edit</span>
                </th>
              </tr>
            </thead>
            <tbody>
              {shown.map((row) => {
                const gaps = missing(row)
                return (
                  <tr key={row.id}>
                    <td>
                      <b>{nameIn(row, 'en')}</b>
                      {row.is_custom && <div className="hw-mute hw-sm">Added by a user</div>}
                    </td>
                    <td data-label="Translations">
                      {gaps.length ? (
                        <span className="hw-tag hw-wait">{gaps.join(' and ')} missing</span>
                      ) : (
                        <span className="hw-mute">Complete</span>
                      )}
                    </td>
                    <td className="hw-right">
                      <button
                        type="button"
                        className="hw-btn"
                        aria-label={`Edit ${nameIn(row, 'en')}`}
                        onClick={() => setEditing(row)}
                      >
                        Edit
                      </button>
                    </td>
                  </tr>
                )
              })}
            </tbody>
          </table>
        </div>
      )}
      {editing && (
        <EditDialog
          row={editing}
          onClose={() => setEditing(null)}
          onSaved={(row) => {
            setRows((prev) => prev.map((r) => (r.id === row.id ? row : r)))
            setEditing(null)
            notify('Category saved')
          }}
        />
      )}
    </div>
  )
}

function EditDialog({
  row,
  onClose,
  onSaved,
}: {
  row: CategoryRow
  onClose: () => void
  onSaved: (row: CategoryRow) => void
}) {
  const [names, setNames] = useState<Record<string, string>>(() =>
    Object.fromEntries(LOCALES.map(([code]) => [code, nameIn(row, code)])),
  )
  const [texts, setTexts] = useState<Record<string, string>>(() =>
    Object.fromEntries(
      LOCALES.map(([code]) => [code, row.description_i18n?.[code] ?? (code === 'en' ? row.description ?? '' : '')]),
    ),
  )
  const [icon, setIcon] = useState(row.icon ?? '')
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState<string | null>(null)

  async function save(e: FormEvent) {
    e.preventDefault()
    if (!names.en.trim()) {
      setError('The English name is needed.')
      return
    }
    setBusy(true)
    setError(null)
    try {
      const res = await updateCategory({ id: row.id, nameI18n: names, descriptionI18n: texts, icon })
      onSaved(res.row ?? row)
    } catch (err) {
      setError(errorText(err))
      setBusy(false)
    }
  }

  return (
    <Modal show centered onHide={onClose} aria-labelledby="category-title">
      <Modal.Body className="hw-dialog">
        <form onSubmit={(e) => void save(e)}>
          <h2 id="category-title">Edit {nameIn(row, 'en')}</h2>
          {LOCALES.map(([code, label]) => (
            <fieldset key={code} className="hw-group">
              <legend>{label}</legend>
              <label className="hw-field">
                Name
                <input
                  lang={code}
                  value={names[code]}
                  onChange={(e) => setNames((p) => ({ ...p, [code]: e.target.value }))}
                />
              </label>
              <label className="hw-field">
                Description (optional)
                <textarea
                  rows={2}
                  lang={code}
                  value={texts[code]}
                  onChange={(e) => setTexts((p) => ({ ...p, [code]: e.target.value }))}
                />
              </label>
            </fieldset>
          ))}
          <label className="hw-field">
            Icon name
            <input value={icon} onChange={(e) => setIcon(e.target.value)} aria-describedby="icon-help" />
          </label>
          <p id="icon-help" className="hw-mute hw-sm">
            Must match an icon in the app, for example “cleaning”. Leave it as it is if you’re not sure.
          </p>
          {error && (
            <p className="hw-error" role="alert">
              {error}
            </p>
          )}
          <div className="hw-acts hw-end">
            <button type="button" className="hw-btn" onClick={onClose} disabled={busy}>
              Cancel
            </button>
            <button type="submit" className="hw-btn hw-primary" disabled={busy}>
              {busy ? 'Saving…' : 'Save'}
            </button>
          </div>
        </form>
      </Modal.Body>
    </Modal>
  )
}
