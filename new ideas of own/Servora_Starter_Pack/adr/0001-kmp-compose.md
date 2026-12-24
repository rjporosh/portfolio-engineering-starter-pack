# ADR 0001 — KMP + Compose Multiplatform
Status: Proposed

Context: One product targets Android, iOS, tablets, macOS and Windows.  
Decision: Share domain, data and much of UI with KMP/Compose; isolate platform capabilities behind adapters.  
Consequences: Validate current platform support/toolchain; background location, push, secure storage and lifecycle require native integration and per-platform tests.
