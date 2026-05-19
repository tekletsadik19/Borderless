# Clean Architecture

## Architecture Goals

- Keep the Flutter app fast, testable, and independent from provider-specific details.
- Make money movement domain logic explicit and isolated from UI, transport, and storage.
- Allow rapid market launches through configuration and provider adapters.
- Preserve auditability, idempotency, and reconciliation as first-class design constraints.

## Flutter App Architecture

Use feature-first clean architecture:

```text
lib/
  main.dart
  src/
    app/
      app.dart
      bootstrap.dart
      router/
      theme/
      localization/
    core/
      config/
      errors/
      network/
      observability/
      security/
      storage/
      utils/
    features/
      auth/
        domain/
        application/
        data/
        presentation/
      onboarding/
      wallet/
      exchange/
      payments/
      activity/
      profile/
      support/
    shared/
      domain/
      presentation/
      widgets/
```

## Layer Rules

- `presentation` owns widgets, screens, controllers, view models, and UI state.
- `application` owns use cases, orchestration, command handlers, and read models.
- `domain` owns entities, value objects, repository contracts, policies, and domain errors.
- `data` owns DTOs, mappers, API clients, local caches, repository implementations, and provider SDK wrappers.
- Inner layers never import outer layers.
- Domain objects never depend on Flutter widgets, HTTP libraries, local storage, or provider SDKs.

## Recommended Flutter Stack

Keep the stack boring and productive:

- Routing: `go_router`.
- State management and dependency graph: `riverpod` or `flutter_riverpod`.
- HTTP: `dio` with interceptors for auth, correlation IDs, retries, and telemetry.
- Immutable models: `freezed` plus `json_serializable`.
- Secure storage: platform keychain/keystore wrapper.
- Local cache: `drift` or `isar` only when offline read performance requires it.
- Observability: crash reporting, structured logs, traces, and user action breadcrumbs.
- Feature flags and remote config: provider-neutral wrapper owned by `core/config`.

Do not add these packages until each feature needs them. The docs define the direction; implementation should stay lean.

## Encryption Boundary

Encryption lives behind `core/security` interfaces:

- `EncryptionService`: encrypts and decrypts values for app-owned secure payloads.
- `EncryptionKeyStore`: stores and rotates encoded key material through platform-backed storage.
- `SecureValueStore`: stores sensitive app values without exposing the storage provider to features.

If Encry is the chosen encryption dependency, only the implementation inside `core/security` should import it. Features should depend on Borderless interfaces, not package APIs.

## State Management Pattern

Use command/query separation in the app:

- Queries load dashboard, balances, transactions, profile, limits, and configuration.
- Commands perform signup, verify identity, create quote, accept quote, initiate payment, cancel payment, freeze card, and update security settings.
- Commands return explicit domain states instead of raw HTTP status codes.
- Controllers expose small UI states: loading, ready, submitting, success, recoverable error, blocked, and offline.

## API Boundary

Flutter should call a Borderless backend API, not provider APIs directly, except for approved identity/KYC SDK flows.

Every mutating API request must include:

- Idempotency key.
- Device ID or installation ID.
- Correlation ID.
- Auth token.
- App version and platform.
- Locale and timezone where relevant.

Every response that can affect user trust should include:

- Stable resource ID.
- Human-safe status.
- Server timestamp.
- Support reference.
- Next allowed actions.

## Backend System Shape

Start with a modular monolith. The app currently contains only Flutter code, so backend code can live in a separate repo or future workspace package.

```text
api-gateway / bff
  identity module
  customer module
  wallet-ledger module
  fx module
  payments module
  compliance-risk module
  notifications module
  admin-ops module
  audit module
```

Recommended production boundaries:

- API Gateway/BFF: auth enforcement, request shaping, rate limits, app compatibility.
- Identity: credentials, passkeys, device binding, sessions, MFA, recovery.
- Customer: profile, KYC state, addresses, tax residency, preferences.
- Wallet Ledger: accounts, balances, postings, holds, journal entries, statements.
- FX: quotes, rate provider adapters, fees, accepted conversions, expiry.
- Payments: funding, withdrawals, internal transfers, provider callbacks, payment status.
- Compliance Risk: sanctions, PEP, transaction monitoring, limits, manual review.
- Notifications: push, email, SMS, in-app messages, templates.
- Admin Ops: support tools, compliance queues, overrides, case notes.
- Audit: immutable operational and security event trail.

## Provider Adapter Pattern

All external providers sit behind ports:

- `KycProvider`
- `SanctionsProvider`
- `FxRateProvider`
- `BankingProvider`
- `CardIssuerProvider`
- `PaymentRailProvider`
- `NotificationProvider`

Provider adapters must translate provider-specific status into Borderless domain status. Provider callbacks should be authenticated, replay-protected, idempotent, and captured as raw immutable events before business processing.

## Data Consistency

- Use a relational database for the ledger and transactional domain.
- Use database transactions for journal entries and balance projections.
- Use an outbox table for reliable event publishing.
- Use idempotency records for every external or mutating command.
- Use append-only audit logs for admin and security-sensitive actions.
- Use read models for fast dashboards and activity screens.

## Performance Principles

The app should feel instant, but never fake money state.

- Cache non-sensitive configuration, feature flags, supported currencies, and static copy.
- Cache recent activity locally only with secure storage rules and clear invalidation.
- Show skeleton states for dashboard and activity.
- Refresh balances on resume, pull-to-refresh, successful commands, and push events.
- Use pagination for transaction history.
- Preload exchange currency metadata and fee configuration.
- Keep app startup free of heavy synchronous work.
- Use deferred initialization for analytics, remote config, and non-critical SDKs.

## Error Model

Errors must be domain-shaped:

- `AuthenticationRequired`
- `KycRequired`
- `KycPending`
- `JurisdictionUnsupported`
- `LimitExceeded`
- `InsufficientFunds`
- `QuoteExpired`
- `RateUnavailable`
- `PaymentUnderReview`
- `PaymentFailed`
- `ProviderUnavailable`
- `NetworkUnavailable`
- `UnknownRecoverable`

Do not expose provider error codes directly to the UI. Log and map them.

## Testing Pyramid

- Domain tests for money, FX, ledger rules, limits, and state transitions.
- Application tests for use cases and command orchestration.
- Data tests for DTO mapping, repository behavior, idempotency, and retry policies.
- Widget tests for key screens and state rendering.
- Golden tests for financial UI precision and responsive layout.
- Contract tests between mobile and backend OpenAPI schemas.
- End-to-end smoke tests for onboarding, funding, exchange, withdrawal, and failed states.
