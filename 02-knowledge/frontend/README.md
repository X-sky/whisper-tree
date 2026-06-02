# frontend

UI engineering: rendering, state management, web standards, and client-side architecture.

## What belongs here

- Rendering models (CSR, SSR, SSG, ISR) and their tradeoffs
- State management patterns and when each applies
- Web standards: HTTP, WebSocket, Service Worker, WebRTC
- Framework internals (React reconciliation, Vue reactivity)
- Performance optimization: bundle size, lazy loading, cache strategies
- Accessibility and responsive design principles

## What does NOT belong here

- CSS property references → focus on concepts and patterns
- "Frontend大全" overview files → atomic notes instead
- Component code snippets without explanation → add the WHY

## Learning principles

1. **Understand the browser**: Frontend knowledge starts with understanding how the browser works (event loop, rendering pipeline, V8)
2. **Tradeoffs over trends**: Every frontend pattern has a cost. Document what you gain and what you lose
3. **Link across domains**: Frontend connects to [[backend]] APIs, [[devops]] build pipelines, and [[system-design]] architecture

## Naming examples

- `ReactReconciliation.md`
- `VirtualDOM.md`
- `SSR vs CSR.md`
- `Closure.md`
- `WebWorker.md`
- `ServiceWorker缓存策略.md`