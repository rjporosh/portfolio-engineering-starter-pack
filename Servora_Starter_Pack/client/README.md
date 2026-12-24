# KMP Client Structure

Use current official Kotlin Multiplatform/Compose Multiplatform templates and verify current compatibility before pinning versions.

Suggested modules:
`shared:core`, `shared:domain`, `shared:data`, `shared:designsystem`, `shared:features:auth`, `shared:features:customer`, `shared:features:technician`, `shared:features:admin`, `androidApp`, `iosApp`, `desktopApp`.

Shared: entities, validation, use cases, repository interfaces, DTO mapping, sync orchestration. Platform-specific: background location, push, secure storage, camera, file picker, OS permissions and background scheduling.

Adaptive UI: compact bottom bar; medium navigation rail; expanded sidebar/master-detail. Avoid fixed device dimensions. Test resize, orientation, split view, large text and keyboard navigation.
