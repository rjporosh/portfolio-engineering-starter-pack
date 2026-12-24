# ADR 0002 — ASP.NET Core Modular Monolith
Status: Proposed

Start with one deployable backend and explicit module boundaries. PostgreSQL is canonical. Use an outbox for reliable external events. Extract microservices only when independent scaling, ownership or deployment needs justify the operational cost.
