package com.siraj.app.domain

import java.time.ZonedDateTime

enum class AlarmKind { SEHRI, IFTAR, FAJR, DHUHR, ASR, MAGHRIB, ISHA }

data class AlarmEvent(
    val id: String,
    val kind: AlarmKind,
    val fireAt: ZonedDateTime,
    val soundAssetId: String?,
    val enabled: Boolean
)
