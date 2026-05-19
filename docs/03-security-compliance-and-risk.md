# Security Compliance And Risk

## Important Note

This document is an engineering planning baseline, not legal advice. Before moving real money, the target jurisdictions, product model, partner contracts, licensing position, disclosures, privacy obligations, and compliance program must be reviewed by qualified counsel and compliance leadership.

## Security Posture

Borderless handles money movement, identity evidence, personal data, device signals, and payment metadata. Treat the app as high risk from day one.

Baseline requirements:

- Secure SDLC with threat modeling for each major flow.
- Strong authentication with passkey-ready design, MFA, device binding, session rotation, and account recovery controls.
- Biometric unlock for local app access, backed by platform secure storage.
- Secrets stored only in iOS Keychain and Android Keystore-backed storage.
- TLS everywhere; certificate pinning decision should be threat-modeled against operational risk.
- No sensitive data in logs, analytics events, screenshots, push text, or crash reports.
- Jailbreak/root, emulator, tamper, and debug-signal detection as risk inputs, not sole access decisions.
- Least-privilege backend IAM and separate production access paths.
- Immutable audit logs for admin, support, compliance, security, and ledger-impacting actions.

## Mobile App Security

Align the mobile app with OWASP MASVS control groups:

- Secure storage for tokens, PII fragments, device binding material, and cached account data.
- Cryptography through platform and vetted libraries only.
- Authentication and authorization checks server-side.
- Network communication with modern TLS and strict certificate validation.
- Platform interaction reviews for deep links, clipboard, screenshots, biometrics, and app switching.
- Code hardening, dependency scanning, build provenance, and release signing.
- Resilience controls for tampering and reverse engineering where appropriate.
- Privacy controls for consent, telemetry, analytics, and data minimization.

Reference: https://mas.owasp.org/MASVS/

## Identity And Authentication

Use NIST SP 800-63-4 as a design reference for identity proofing, authenticator management, and federation decisions.

Launch target:

- Email or phone verification for account creation.
- Passkey-ready account model.
- Device binding for trusted devices.
- Step-up authentication for high-risk actions.
- Session revocation from profile and support.
- Recovery flow with fraud controls and cooling-off periods.
- Risk engine inputs for impossible travel, new device, velocity, changed beneficiary, and unusual transaction.

Reference: https://pages.nist.gov/800-63-4/sp800-63.html

## KYC KYB And AML

For consumer launch, KYC must be integrated before money movement:

- Collect only necessary identity attributes for target jurisdictions and providers.
- Use a KYC provider for document verification, selfie/liveness, sanctions, PEP, and adverse media where required.
- Store provider decisions, evidence references, and audit metadata.
- Avoid storing raw identity documents unless legally required and approved.
- Maintain manual review queues for failed, uncertain, or high-risk cases.
- Apply transaction monitoring rules for velocity, structuring, unusual corridors, high-risk jurisdictions, and source-of-funds triggers.
- Define suspicious activity escalation procedures with compliance ownership.

## Money Services And Licensing

In the United States, FinCEN states that money services businesses include money transmitters, and there is no activity threshold for money transmission. A business moving customer funds must treat licensing and registration analysis as a launch blocker, not a cleanup task.

Reference: https://www.fincen.gov/resources/money-services-business-msb-registration

For EU/UK-style payment services, strong customer authentication and secure communication requirements may apply depending on the product and regulated partner model.

Reference: https://www.eba.europa.eu/legacy/regulation-and-policy/regulatory-activities/payment-services-and-electronic-money-0?_169_recordId=1361779&_169_struts_action=%2Fdynamic_data_list_display%2Fview_record&p_p_id=169&p_p_lifecycle=0&p_p_mode=view&p_p_state=maximized

## PCI And Cards

If Borderless stores, processes, transmits, or can impact cardholder data or sensitive authentication data, PCI DSS scope applies. The fastest launch path is to keep card data out of Borderless systems using tokenized provider components and hosted or SDK-based collection.

Engineering rules:

- Do not store PAN, CVV, magnetic stripe data, or raw card credentials.
- Use provider tokenization for top-ups and card issuing.
- Segment card-related systems and restrict access.
- Keep data-flow diagrams and PCI scope diagrams current.
- Validate provider PCI responsibilities in contracts and architecture reviews.

Reference: https://www.pcisecuritystandards.org/standards/pci-dss/

## Cross-Border Payment Data

For cross-border payments, design payment instructions and beneficiary data so they can align with ISO 20022-style structured data. This reduces future integration pain with banks, payment providers, and settlement networks.

Reference: https://www.bis.org/cpmi/publ/d230.htm

## Privacy

Privacy must be designed into the product:

- Data minimization by flow.
- Purpose limitation for analytics and risk signals.
- Consent capture where required.
- Data retention schedules for KYC, transaction, support, and audit data.
- Export and deletion workflows subject to financial recordkeeping obligations.
- Privacy-safe telemetry event names and payload review.
- Clear production access policy for customer PII.

## Risk Controls

Launch with configurable controls:

- Per-customer limits by KYC tier.
- Per-rail and per-currency limits.
- Velocity checks over rolling windows.
- Device and session risk scoring.
- Beneficiary change cooling-off period for risky accounts.
- Manual review for high-risk transfers.
- Sanctions and high-risk jurisdiction screening.
- Account freeze, payment hold, and withdrawal block capabilities.

## Admin And Support Controls

Admin tools are sensitive financial systems.

- Role-based access control.
- Step-up auth for privileged actions.
- Maker-checker approval for balance, limit, KYC, and account state changes.
- Full audit trail.
- Case notes with structured reasons.
- No raw secrets visible to support.
- Production data access reviewed and logged.

## Incident Response

Prepare runbooks before launch:

- Account takeover.
- Provider outage.
- Payment stuck or duplicated.
- Ledger reconciliation break.
- Suspicious transaction spike.
- Data exposure.
- Mobile app release rollback.
- Compromised admin account.
- Push notification or email mis-send.

Each runbook needs owner, severity levels, communication templates, customer impact rules, and post-incident review process.

