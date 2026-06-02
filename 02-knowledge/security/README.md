# security

Authentication, encryption, threat modeling, and secure engineering practices.

## What belongs here

- Auth patterns (OAuth2, JWT, session, SAML)
- Encryption concepts (TLS, AES, RSA, hashing)
- Threat modeling frameworks (STRIDE, DREAD)
- Common vulnerability classes (OWASP top 10)
- Secure development practices
- Compliance and regulatory concepts

## What does NOT belong here

- Tool-specific security configs without explanation → explain WHY
- Copy-pasted security checklists → process into your understanding
- "Security大全" overviews → atomic notes instead

## Learning principles

1. **Think like an attacker**: For every concept, ask — how would this be exploited? What assumption does the defense rely on?
2. **Link to real incidents**: Every security concept connects to a real-world breach or vulnerability
3. **Security is architecture**: Auth decisions are system design decisions → link to [[system-design]]

## Naming examples

- `OAuth2Flow.md`
- `JWT vs Session.md`
- `TLS握手流程.md`
- `SQLInjection防御.md`
- `STRIDE威胁模型.md`
- `RBAC vs ABAC.md`