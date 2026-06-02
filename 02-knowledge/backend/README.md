# backend

Server-side engineering: APIs, frameworks, concurrency, message queues, and system internals.

## What belongs here

- Framework internals and design patterns
- API design principles and tradeoffs
- Concurrency models (thread pool, async, event-driven)
- Message queue patterns (Kafka, Pulsar, RabbitMQ)
- Service mesh, RPC, and communication patterns
- Error handling, retry, and resilience patterns

## What does NOT belong here

- "Backend大全" — write atomic notes on specific topics
- Language-specific syntax references → focus on concepts, not syntax
- Copy-pasted Stack Overflow answers → process into your understanding

## Learning principles

1. **Focus on why, not how**: Why does an event loop work? Why is async better for I/O-bound tasks? Not just "here's the code"
2. **Compare alternatives**: When noting a pattern, always ask — what else could I do? What did I sacrifice?
3. **Link to system design**: Backend concepts connect to [[system-design]] patterns

## Recommended record format

Use [[templates/Concept Note]] for concepts, [[templates/Decision Record]] for tradeoff-heavy topics.

## Naming examples

- `EventLoop.md`
- `ConsistentHashing.md`
- `RetryPattern.md`
- `REST vs gRPC.md`
- `AsyncIO模型.md`
- `ConnectionPooling.md`