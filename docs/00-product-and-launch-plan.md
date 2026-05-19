# Product And Launch Plan

## Vision

Build a Revolut-like multi-currency wallet with a sharper first launch: a clean mobile experience, core wallet capability, trusted onboarding, transparent FX, and payment flows that can be expanded market by market.

## Target Users

- International professionals who receive, hold, exchange, and send money across currencies.
- Freelancers and remote workers who need local currency balances and transparent conversion.
- Frequent travelers who want card spend, quick exchange, and clear transaction history.
- Early business users can be considered later, but consumer launch should stay focused first.

## MVP Scope

The first public launch should include:

- Account creation with email or phone, passkey-ready authentication, device binding, and biometric unlock.
- KYC onboarding through a verified provider, with pending, approved, rejected, and retry states.
- Multi-currency wallet dashboard with available and reserved balances.
- Currency accounts for a small initial set, for example USD, EUR, GBP.
- Live FX quote, fee preview, quote expiry, and conversion confirmation.
- Internal ledger-backed wallet transfers between the user's own currency balances.
- External top-up and withdrawal through partner rails where legally and commercially available.
- Transaction timeline with status, amount, counterparty, fees, FX rate, and support reference.
- Push and in-app notifications for onboarding, deposits, withdrawals, FX, failed payments, and security events.
- Limits, source-of-funds prompts, and manual review states.
- Customer support entry points from failed, delayed, or disputed transactions.

## Explicit Non-Goals For First Launch

- Direct custody without a regulated partner or license.
- Direct card issuing without an issuer processor and card program approval.
- Crypto, margin, investments, lending, or yield.
- Business accounts, payroll, bulk payments, and invoicing.
- Complex rewards, social feeds, or marketplace features.
- Supporting every country on day one.

## Speed-Of-Light Launch Strategy

Fast launch comes from a narrow, high-quality first market and partner-first regulated operations.

1. Pick one launch corridor.
   Example: EU/UK users with EUR, GBP, and USD wallet balances, or US users with USD wallet plus limited FX. Final corridor depends on licensing and partner availability.

2. Use provider sandboxes immediately.
   KYC, sanctions, account funding, payout, card issuing, and FX providers should be integrated behind ports so the app can swap providers without rewriting the domain.

3. Build a modular monolith backend first.
   Start with one deployable backend split into strict modules: identity, customer, wallet ledger, FX, payments, compliance, notifications, support, admin, and audit. Extract services only after traffic and team size make it necessary.

4. Keep mobile independent of provider details.
   Flutter talks to a Borderless API facade, never directly to banking or KYC providers except where a secure provider SDK is mandatory.

5. Feature flag market and provider behavior.
   Currency availability, payment rails, limits, fee tables, card features, onboarding steps, and support routing must be remotely configurable.

6. Reconcile before scaling.
   No launch without daily automated reconciliation between the Borderless ledger, provider ledgers, bank statements, and settlement files.

## Product Pillars

- Trust: clear balances, precise states, strong authentication, no hidden fees.
- Speed: instant app open, fast quote flow, optimistic UI where safe, reliable background refresh.
- Transparency: every transaction has a status, timeline, fee, rate, and support reference.
- Control: spending limits, security settings, device management, alerts, and account freeze support.
- Operability: support and compliance teams can see what happened without asking engineers to query production databases.

## First Launch Success Metrics

- Onboarding completion rate.
- KYC pass, retry, and manual-review rates.
- Time from signup to first funded balance.
- FX quote-to-conversion completion.
- Payment success and reversal rates.
- Ledger/provider reconciliation breaks per day.
- App cold start and dashboard load time.
- Crash-free sessions.
- Support tickets per 1,000 active users.
- Fraud, AML, and chargeback indicators.

## Core Screens

- Splash and secure unlock.
- Signup, login, passkey setup, biometric setup.
- KYC onboarding with provider handoff and review states.
- Home dashboard with total value and currency balances.
- Currency detail with balance, account details, transactions, and actions.
- Exchange quote and confirmation.
- Add money, send money, withdraw, and transfer between own balances.
- Transaction detail with status timeline.
- Activity search and filters.
- Profile, limits, security, devices, statements, help, and legal documents.

## Launch Readiness Gates

- Legal and compliance sign-off for target jurisdictions and provider model.
- Provider contracts, sandbox certification, production credentials, and fallback procedures.
- Threat model reviewed for mobile, API, ledger, admin, and provider callbacks.
- Ledger invariants covered by automated tests.
- Reconciliation reports running with alerting.
- Security monitoring and incident response runbooks active.
- Customer support console can resolve common launch issues.
- App Store and Play Store privacy declarations verified.

