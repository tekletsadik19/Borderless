# Delivery Roadmap

## Operating Model

Run the launch in parallel lanes:

- Mobile app.
- Backend/API.
- Ledger and reconciliation.
- Provider integrations.
- Compliance/risk operations.
- Design and content.
- QA, release, and observability.

The critical path is not the dashboard UI. The critical path is regulated money movement: partner onboarding, KYC, ledger correctness, payment state handling, reconciliation, and support operations.

## Phase 0: Foundation

Target: 1 week.

Outcomes:

- Confirm launch market, currency set, and regulated partner model.
- Choose KYC, banking/payment, FX, card, notification, analytics, and crash providers.
- Define product states for KYC, wallet, FX, payments, support, and limits.
- Create API contract draft for mobile.
- Add CI for Flutter analyze, format, tests, and build checks.
- Set up environments: local, dev, staging, production.
- Set up feature flag and remote config strategy.

## Phase 1: App Shell And Domain Skeleton

Target: 1 to 2 weeks.

Outcomes:

- Implement Flutter clean architecture folders.
- Add app bootstrap, router, theme, error boundary, and environment config.
- Add auth and secure session skeleton.
- Add wallet dashboard using mocked API data.
- Add transaction timeline with typed states.
- Add exchange quote UI with mocked quote lifecycle.
- Add design system primitives for money, status, forms, lists, sheets, and action bars.
- Add unit/widget tests for foundational components.

## Phase 2: Backend Core And Ledger

Target: 2 to 3 weeks.

Outcomes:

- Implement identity, customer, wallet ledger, FX, and payments modules.
- Implement idempotency middleware.
- Implement double-entry journal entries and balance projections.
- Implement audit log and outbox.
- Implement OpenAPI contract and generated mobile client.
- Implement provider callback ingestion with replay protection.
- Implement reconciliation import format and break reporting.
- Cover ledger invariants with automated tests.

## Phase 3: Provider Sandboxes

Target: 2 to 4 weeks, depends on provider readiness.

Outcomes:

- KYC session creation and decision callbacks.
- Sanctions/PEP screening hooks.
- Account funding sandbox flow.
- Withdrawal/payout sandbox flow.
- FX quote provider or internal rate source adapter.
- Notification provider integration.
- Optional card issuing sandbox if card is in launch scope.
- Admin/support view for customer, KYC, payment, and reconciliation states.

## Phase 4: End-To-End Product

Target: 2 weeks.

Outcomes:

- User can sign up, verify identity, view wallet, add money, exchange, withdraw, and inspect transaction details in staging.
- All money-moving commands are idempotent.
- All provider callbacks are captured and mapped.
- Customer-facing statuses match support/admin statuses.
- Push and in-app notifications work for key lifecycle changes.
- Limits and manual review states are visible in app.
- App handles offline, provider unavailable, quote expired, KYC pending, and payment failed states.

## Phase 5: Hardening And Launch

Target: 2 weeks minimum.

Outcomes:

- Threat model complete.
- Security review complete.
- TestFlight/Internal App Sharing beta complete.
- Performance targets met.
- Reconciliation reports run daily.
- Support runbooks rehearsed.
- Compliance review queues tested.
- App Store and Play Store submissions prepared.
- Production credentials rotated into secret manager.
- Launch dashboard and alerts live.

## Suggested Sprint Backlog

### Sprint 1

- Create app architecture folders.
- Add router, theme, config, and app bootstrap.
- Add wallet dashboard mock.
- Add money and currency value objects.
- Draft backend OpenAPI for dashboard, balances, activity, quote, and payments.

### Sprint 2

- Add auth flow and secure storage wrapper.
- Add KYC onboarding UI states.
- Add exchange quote flow with mocked API.
- Add transaction list and detail screens.
- Add widget and domain tests.

### Sprint 3

- Integrate backend dev API.
- Add idempotency/correlation headers.
- Implement real dashboard and activity queries.
- Implement quote creation and acceptance.
- Add error mapping and retry behavior.

### Sprint 4

- Integrate KYC sandbox.
- Integrate top-up/withdrawal sandbox.
- Add support references and payment timelines.
- Add notifications.
- Add observability and crash reporting.

### Sprint 5

- Harden security.
- Run E2E tests.
- Complete reconciliation and admin workflows.
- Run beta.
- Fix launch blockers.

## Definition Of Done

For any feature involving money, identity, or compliance:

- Domain behavior tested.
- UI states tested for loading, success, failure, blocked, and retry.
- API contract updated.
- Idempotency behavior defined.
- Audit events defined.
- Telemetry events reviewed for privacy.
- Support/admin visibility available.
- Error copy approved.
- Feature flag behavior defined.
- Rollback behavior understood.

## Production Readiness Checklist

- Flutter analyze passes.
- Unit, widget, and E2E smoke tests pass.
- API contract tests pass.
- Ledger invariant tests pass.
- Provider callback replay tests pass.
- Reconciliation job tested with sample breaks.
- Secrets stored outside code and rotated.
- Monitoring dashboards live.
- Alerts route to owners.
- Incident runbooks approved.
- Privacy and store declarations reviewed.
- Legal/compliance sign-off recorded.

