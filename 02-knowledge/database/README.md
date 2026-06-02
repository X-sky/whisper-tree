# database

Storage engines, query optimization, data modeling, and distributed data systems.

## What belongs here

- Storage engine internals (B-Tree, LSM-Tree, hash index)
- Query optimization and execution plans
- Data modeling patterns and normalization
- Distributed database challenges (replication, sharding, consistency)
- Specific database concepts per engine (Redis, PostgreSQL, MySQL, MongoDB)
- Transaction models and isolation levels

## What does NOT belong here

- SQL syntax references → focus on concepts and internals
- "Database大全" overview files → atomic notes instead
- Configuration snippets without understanding → add the WHY

## Learning principles

1. **One concept per note**: `Redis缓存击穿.md`, not `Redis大全.md`
2. **Understand the engine**: Knowing that PostgreSQL uses MVCC changes how you think about every query
3. **Link to system design**: Database choices are architecture decisions → link to [[system-design]]

## Naming examples

- `BTree vs LSMTree.md`
- `MVCC.md`
- `Redis缓存击穿.md`
- `Redis持久化.md`
- `IsolationLevel.md`
- `ShardingStrategy.md`
- `WriteAheadLog.md`