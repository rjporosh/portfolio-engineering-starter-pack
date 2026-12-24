package com.siraj.app.domain

import java.time.LocalDate
import java.time.LocalTime
import java.time.ZoneId

data class PrayerDay(
    val date: LocalDate,
    val zoneId: ZoneId,
    val fajr: LocalTime,
    val sunrise: LocalTime,
    val dhuhr: LocalTime,
    val asr: LocalTime,
    val maghrib: LocalTime,
    val isha: LocalTime,
    val source: String,
    val calculationMethod: String,
    val confirmedByUser: Boolean
)
