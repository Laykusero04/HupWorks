/**
 * Holds one decision for a few seconds before it is sent, so Undo can cancel it
 * completely. Undoing after saving would not be enough: an employer's first
 * approval permanently allows posting jobs (migration 0061).
 * If the page is closed before it is sent, nothing was changed.
 */
export type HeldAction = {
  commit: () => Promise<unknown>
  revert: () => void
}

export function createHolder(opts: {
  delayMs: number
  onHeld: (held: boolean) => void
  onSaved: () => void
  onError: (err: unknown) => void
}) {
  let held: HeldAction | null = null
  let timer: ReturnType<typeof setTimeout> | undefined
  let saving: Promise<void> = Promise.resolve()

  /** Sends the held decision now. Resolves when every save has finished. */
  function flush(): Promise<void> {
    clearTimeout(timer)
    const action = held
    if (action) {
      held = null
      opts.onHeld(false)
      saving = saving.then(async () => {
        try {
          await action.commit()
          opts.onSaved()
        } catch (err) {
          action.revert()
          opts.onError(err)
        }
      })
    }
    return saving
  }

  function hold(action: HeldAction) {
    void flush()
    held = action
    timer = setTimeout(() => void flush(), opts.delayMs)
    opts.onHeld(true)
  }

  function undo() {
    clearTimeout(timer)
    const action = held
    held = null
    opts.onHeld(false)
    action?.revert()
  }

  return { hold, undo, flush, isHeld: () => held !== null }
}
