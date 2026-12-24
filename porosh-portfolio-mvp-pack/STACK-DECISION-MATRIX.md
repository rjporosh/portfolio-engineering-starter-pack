# Stack Decision Matrix — 2026-12-24

| Project | Backend / platform | Frontend | ORM / local persistence | MVP architecture |
|---|---|---|---|---|
| RelayForge | Node 26 LTS, NestJS 12 | Next.js 16.5, React 19.3 | TypeORM + SQLite `:memory:` | Modular monolith |
| DocuMind | Python 3.15, FastAPI 0.168 | Next.js 16.5, React 19.3 | SQLAlchemy + SQLite memory | Modular monolith |
| FreshRoute | Java 25, Spring Boot 4.2 | Angular 22 | Spring Data JPA/Hibernate + H2 memory | Modular monolith |
| PocketLedger | Kotlin 2.5 | Jetpack Compose | Room / SQLite | MVVM + repository |
| QueueCare | React Native 0.88, Expo SDK 58 stable | Native RN UI | expo-sqlite | Feature-first + repository |
| FreshKeep | Flutter 3.50.4 / Dart 3.14.4 | Material 3 | Drift / SQLite | Clean Architecture |
| FieldOps | .NET 11 / MAUI 11 | MAUI XAML | SQLite-net-pcl | MVVM |

**Why Expo SDK 58:** Expo SDK 59 is beta on 2026-12-24; use stable packages only for a build-clean MVP.
