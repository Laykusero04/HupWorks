import type { ContractRow, ReportRow } from './adminApi'

type ContractState = Pick<ContractRow, 'status' | 'payment_received_at'>

/** Current contract status in plain words, with its tag colour. */
export function contractStatus(c: ContractState): [string, string] {
  switch (c.status) {
    case 'completed':
      return c.payment_received_at
        ? ['Finished and paid', 'hw-ok']
        : ['Finished, payment not confirmed', 'hw-wait']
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

/**
 * The app sends this fixed text when someone blocks a user they still have an
 * open or unpaid job with (BlockingReasonPopUp in seller_popup.dart). Keep the
 * two in step: if the app text changes, the report simply shows as a normal one.
 */
const AUTO_TEXT =
  /^Blocked .+ while an open or unpaid job may still exist\. Please review payment status\.$/s

export function isAutomatic(r: Pick<ReportRow, 'details' | 'reason'>): boolean {
  return r.reason === 'Payment or contract dispute' && AUTO_TEXT.test(r.details?.trim() ?? '')
}

/** What to do next with an automatic report, based on the contract as it is now. */
export function automaticAdvice(order: ContractState | null | undefined): string {
  if (!order) {
    return 'No contract is linked to this report any more. Look for their names under Contracts.'
  }
  switch (order.status) {
    case 'completed':
      return order.payment_received_at
        ? 'The job is finished and paid, so there is probably nothing left to do.'
        : 'Ask both people whether the job was paid.'
    case 'cancelled':
      return 'The contract was cancelled, so there is probably nothing left to do.'
    default:
      return 'The contract is still open. Ask both people whether the job is still going on.'
  }
}
