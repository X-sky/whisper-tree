# system-design

Architecture patterns, distributed systems, scalability, and real-world design case studies.

## What belongs here

- Architecture patterns and their tradeoffs (microservices, monolith, event-driven)
- Distributed systems fundamentals (CAP, consensus, failure models)
- Scalability patterns (sharding, caching, rate limiting)
- Real-world case studies (how large systems are designed)
- Design interview preparation frameworks

## What does NOT belong here

- "SystemDesign大全" mega-files → atomic notes instead
- Memorized interview answers without understanding → write your reasoning
- Generic diagrams without context → explain the constraints and tradeoffs

## Learning principles

1. **Start from constraints**: Every system design is shaped by its constraints (latency, throughput, consistency, cost). Identify them first
2. **Compare alternatives obsessively**: There is no "best" architecture. Every choice has a cost. Document it
3. **Link across all domains**: System design draws from [[backend]], [[database]], [[devops]], [[security]] — link aggressively

## Recommended record format

Use [[templates/Decision Record]] for tradeoff-heavy topics. Use [[templates/Concept Note]] for patterns and fundamentals.

## Naming examples

- `CAP定理.md`
- `Microservices vs Monolith.md`
- `分布式ID生成.md`
- `RateLimiting策略.md`
- `EventDrivenArchitecture.md`
- `ConsistentHashing.md`