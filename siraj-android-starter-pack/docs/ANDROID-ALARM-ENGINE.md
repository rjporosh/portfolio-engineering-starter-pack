# Android Alarm Engine

Not implemented yet. Production scheduler requirements:
- Stable deterministic event IDs and PendingIntent request codes.
- Reconcile after schedule edit, timezone/date change, boot, upgrade and permission change.
- Exact alarms only when justified and permitted; explain Android exact-alarm access.
- Handle Android 13+ notification permission, Doze, OEM battery limits and force-stop.
- A force-stopped app may not receive boot broadcasts until relaunched.
- Test on physical devices across OEMs. Never claim guaranteed delivery outside OS policy.
