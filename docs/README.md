# Borderless Docs

Borderless is a fast-launch, financial-grade Flutter app for a multi-currency wallet experience: hold balances, exchange money, send and receive payments, review transactions, manage limits, and pass onboarding checks with low friction.

The architecture goal is simple: ship quickly without baking in shortcuts that become expensive once real money, identity data, compliance evidence, and customer trust enter the system.

## Docs Map

- [Product And Launch Plan](./00-product-and-launch-plan.md): product scope, MVP, non-goals, launch posture, and success metrics.
- [Clean Architecture](./01-clean-architecture.md): Flutter structure, backend service boundaries, dependency rules, state management, API contracts, and performance principles.
- [Wallet And Ledger Domain](./02-wallet-and-ledger-domain.md): money model, double-entry ledger, FX, transfers, reservations, idempotency, and domain events.
- [Security Compliance And Risk](./03-security-compliance-and-risk.md): mobile security, identity, KYC/KYB, AML, PCI, privacy, auditability, and operational controls.
- [Delivery Roadmap](./04-delivery-roadmap.md): sprint plan, team lanes, release gates, testing strategy, and production readiness checklist.

## Product North Star

Borderless should feel instant, calm, and trustworthy. The user opens the app and sees clear money: balances by currency, usable actions, transparent fees, reliable rates, and no mystery around payment status.

## Launch Principle

Move fast by reducing what we own at launch:

- Use regulated banking, card, KYC, sanctions, and payment partners where possible.
- Own the product experience, domain model, mobile app, API facade, event history, reconciliation, observability, and customer support tooling.
- Defer direct custody, direct card issuing, direct scheme membership, and bespoke payment rails until volume and licensing justify them.

## Architecture Principle

The UI can be beautiful and fast, but the ledger must be boring. Every movement of value is immutable, idempotent, auditable, and reconcilable.

