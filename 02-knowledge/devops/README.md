# devops

CI/CD, infrastructure, containers, observability, and deployment strategies.

## What belongs here

- CI/CD pipeline patterns and tradeoffs
- Container orchestration (Docker, Kubernetes internals)
- Infrastructure as code (Terraform, Pulumi concepts)
- Observability: metrics, logs, traces, and their interplay
- Deployment strategies (blue-green, canary, rolling)
- Network fundamentals: DNS, load balancing, TLS, proxies
- Git workflows and branching strategies

## What does NOT belong here

- YAML configuration examples without explanation → explain the WHY
- "DevOps大全" overviews → atomic notes instead
- Tool version numbers → focus on concepts and patterns that survive version changes

## Learning principles

1. **Understand the problem first**: DevOps exists to solve specific problems (reliability, speed, visibility). Start from the problem, not the tool
2. **Document decisions**: Every infra choice is a tradeoff → use [[templates/Decision Record]]
3. **Link to system design**: DevOps is the implementation layer of [[system-design]] decisions

## Naming examples

- `BlueGreenDeployment.md`
- `CanaryRelease.md`
- `KubernetesPodEviction.md`
- `TerraformState管理.md`
- `Observability三支柱.md`
- `DNS解析流程.md`