# iOS Setup

Requires macOS and compatible Xcode. Deployment target: iOS 16.
Create an Xcode iOS App project named SIRAJ, add `App/` Swift files to the app target,
and add `Sources/SirajCore` as a local Swift package (or use the included package as
the workspace's core package). Set bundle ID under your Apple Developer account.

Run core package tests on macOS:
```bash
swift test
```
No Xcode build or device test was run while creating this archive.
