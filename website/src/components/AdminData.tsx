import {
  createContext,
  useCallback,
  useContext,
  useEffect,
  useMemo,
  useRef,
  useState,
  type ReactNode,
} from 'react'
import { fetchOverview, type AdminOverview } from '../lib/adminApi'
import { errorText } from '../lib/format'
import { createHolder, type HeldAction } from '../lib/heldAction'

const UNDO_MS = 7000

type AdminData = {
  overview: AdminOverview | null
  overviewError: string | null
  refreshOverview: () => Promise<void>
  /** Shows the change now, saves it after a few seconds unless Undo is pressed. */
  hold: (message: string, action: HeldAction) => void
  /** Saves a waiting decision now. Call before loading data or signing out. */
  flush: () => Promise<void>
  notify: (message: string) => void
}

type Toast = { message: string; error?: boolean } | null

const Context = createContext<AdminData | null>(null)

export function AdminDataProvider({ children }: { children: ReactNode }) {
  const [overview, setOverview] = useState<AdminOverview | null>(null)
  const [overviewError, setOverviewError] = useState<string | null>(null)
  const [toast, setToast] = useState<Toast>(null)
  // Separate from other messages, so an error can never hide a live Undo.
  const [undoText, setUndoText] = useState<string | null>(null)
  const undoButton = useRef<HTMLButtonElement>(null)
  const hideTimer = useRef<number | undefined>(undefined)

  const refreshOverview = useCallback(async () => {
    try {
      setOverview(await fetchOverview())
      setOverviewError(null)
    } catch (err) {
      setOverviewError(errorText(err))
    }
  }, [])

  const show = useCallback((next: Toast) => {
    window.clearTimeout(hideTimer.current)
    setToast(next)
    // Errors stay until closed.
    if (next && !next.error) {
      hideTimer.current = window.setTimeout(() => setToast(null), 4000)
    }
  }, [])

  const [holder] = useState(() =>
    createHolder({
      delayMs: UNDO_MS,
      onHeld: (held) => {
        if (!held) setUndoText(null)
      },
      onSaved: () => void refreshOverview(),
      onError: (err) => show({ message: `Not saved. ${errorText(err)}`, error: true }),
    }),
  )

  useEffect(() => {
    void refreshOverview()
    const warn = (e: BeforeUnloadEvent) => {
      if (holder.isHeld()) e.preventDefault()
    }
    window.addEventListener('beforeunload', warn)
    return () => {
      window.removeEventListener('beforeunload', warn)
      void holder.flush()
    }
  }, [holder, refreshOverview])

  // The button that was pressed is gone, so move the keyboard to Undo, and back
  // to the page heading once Undo disappears.
  useEffect(() => {
    if (!undoText) return
    const t = window.setTimeout(() => undoButton.current?.focus({ preventScroll: true }), 50)
    return () => {
      window.clearTimeout(t)
      window.setTimeout(() => {
        if (document.activeElement !== document.body) return
        const h1 = document.querySelector<HTMLElement>('main h1')
        if (!h1) return
        h1.tabIndex = -1
        h1.focus({ preventScroll: true })
      }, 0)
    }
  }, [undoText])

  const value = useMemo<AdminData>(
    () => ({
      overview,
      overviewError,
      refreshOverview,
      hold: (message, action) => {
        holder.hold(action)
        setUndoText(message)
      },
      flush: holder.flush,
      notify: (message) => show({ message }),
    }),
    [overview, overviewError, refreshOverview, holder, show],
  )

  return (
    <Context.Provider value={value}>
      {children}
      <div className="hw-toasts" role="status" aria-live="polite">
        {toast && (
          <div className={`hw-toast${toast.error ? ' hw-toast-error' : ''}`}>
            <span>{toast.message}</span>
            <button type="button" onClick={() => setToast(null)}>
              Close
            </button>
          </div>
        )}
        {undoText && (
          <div className="hw-toast">
            <span>{undoText}</span>
            <button type="button" ref={undoButton} onClick={() => holder.undo()}>
              Undo
            </button>
          </div>
        )}
      </div>
    </Context.Provider>
  )
}

// eslint-disable-next-line react-refresh/only-export-components
export function useAdminData(): AdminData {
  const ctx = useContext(Context)
  if (!ctx) throw new Error('useAdminData must be used within AdminDataProvider')
  return ctx
}
