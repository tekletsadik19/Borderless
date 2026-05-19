# Wallet And Ledger Domain

## Non-Negotiable Ledger Rule

Never update money by overwriting a balance as the source of truth. Balances are projections derived from immutable ledger entries.

## Money Model

Represent money as:

- `currency`: ISO 4217 code, for example `USD`, `EUR`, `GBP`.
- `amount_minor`: integer minor units for normal fiat amounts.
- `scale`: currency exponent from metadata, for example 2 for USD.

For FX rates, use a decimal type with explicit precision and rounding mode. Do not use floating-point numbers for money or rates.

## Core Domain Objects

- `Customer`: legal user profile and KYC state.
- `Wallet`: container for a customer's currency accounts.
- `CurrencyAccount`: balance account for one currency.
- `LedgerAccount`: accounting account used by the double-entry ledger.
- `JournalEntry`: immutable business event that posts balanced ledger lines.
- `Posting`: debit or credit line in a journal entry.
- `Balance`: projected available, reserved, and ledger balance.
- `Reservation`: hold placed before a confirmed outgoing payment or card authorization.
- `FxQuote`: offered exchange rate, fees, expiry, source, and quote ID.
- `Conversion`: accepted FX transaction linked to quote and ledger entries.
- `PaymentInstruction`: request to move money through a rail.
- `Payment`: tracked lifecycle of a funding, withdrawal, internal transfer, or card transaction.
- `Limit`: configured customer, product, rail, currency, and jurisdiction restriction.
- `ComplianceCase`: review state for KYC, AML, sanctions, fraud, or source of funds.

## Balance Types

- Ledger balance: posted funds from immutable entries.
- Reserved balance: funds held for pending payments, card authorizations, or reviews.
- Available balance: ledger balance minus reserved balance.
- Display balance: read model shown in the app, sourced from ledger projections.

## Double-Entry Examples

### Customer top-up confirmed

```text
Debit  Partner settlement clearing account
Credit Customer EUR wallet account
```

### Customer exchanges EUR to USD

```text
Debit  Customer EUR wallet account
Credit Borderless FX EUR position account

Debit  Borderless FX USD position account
Credit Customer USD wallet account

Debit  Customer EUR wallet account
Credit Fee revenue EUR account
```

### Customer withdrawal initiated with reservation

```text
Debit  Customer available EUR wallet account
Credit Customer reserved EUR wallet account
```

### Customer withdrawal settled

```text
Debit  Customer reserved EUR wallet account
Credit Partner settlement clearing account
```

The exact debit/credit direction can be adapted to the accounting convention, but entries must balance per currency. FX conversion should use controlled position accounts or linked per-currency journal entries so every amount remains traceable.

## Ledger Invariants

- Every journal entry has at least two postings.
- Every journal entry balances by currency, or belongs to an atomic FX conversion made of linked balanced entries.
- Every posting belongs to one ledger account and one journal entry.
- Every mutating command is idempotent.
- A customer available balance cannot go below zero unless a product explicitly allows credit.
- A payment cannot settle without a matching instruction, provider event, and ledger entry.
- A provider callback cannot mutate ledger state twice.
- A reversal links to the original journal entry and never deletes it.
- A fee is posted as its own explicit line.
- A rate, fee, and quote expiry used for conversion are stored forever.

## FX Quote Lifecycle

```text
requested -> quoted -> accepted -> booked -> settled
                    -> expired
                    -> rejected
```

Quote rules:

- Quotes have expiry timestamps.
- User sees source amount, target amount, rate, fee, and expiry.
- Acceptance requires idempotency key and quote ID.
- Accepted quote terms are immutable.
- Rate provider failure returns a clear unavailable state, not a stale rate unless explicitly labeled.

## Payment Lifecycle

```text
created -> requires_action -> pending_provider -> processing -> completed
        -> under_review
        -> failed
        -> cancelled
        -> reversed
```

Payment state should be readable by customers and support. Internal provider statuses map into these product states.

## Idempotency

Use idempotency keys for:

- Signup and login callbacks where applicable.
- KYC session creation.
- FX quote acceptance.
- Internal transfer creation.
- Top-up initiation.
- Withdrawal initiation.
- Provider callback processing.
- Admin actions that affect customer access, balances, limits, or cases.

Idempotency records should store request hash, response, status, expiry, and owner.

## Reconciliation

Daily reconciliation is mandatory before public launch:

- Borderless ledger versus provider balance.
- Provider transaction file versus Borderless payments.
- Bank or settlement account statement versus provider file.
- FX provider executed trades versus Borderless conversions.
- Card issuer authorizations, captures, reversals, and chargebacks versus ledger.

Breaks must create operational cases with owner, severity, amount, currency, age, and remediation notes.

## Domain Events

Recommended event names:

- `CustomerRegistered`
- `KycSessionStarted`
- `KycApproved`
- `KycRejected`
- `WalletCreated`
- `CurrencyAccountOpened`
- `FxQuoteCreated`
- `FxQuoteAccepted`
- `ConversionBooked`
- `PaymentInitiated`
- `PaymentRequiresAction`
- `PaymentCompleted`
- `PaymentFailed`
- `PaymentReversed`
- `BalanceProjectionUpdated`
- `LimitExceeded`
- `ComplianceCaseOpened`
- `ComplianceCaseResolved`
- `DeviceBound`
- `SecuritySettingChanged`

Events should use stable schemas and be versioned.

## Statements And Audit

Customer statements must be generated from ledger projections and immutable entries. Admin-visible audit logs must answer:

- Who initiated the action?
- Which device or system performed it?
- What changed?
- What was the previous state?
- Which customer, payment, quote, or case was affected?
- Which support or compliance reason was provided?
- Which correlation ID links the full trace?
