package com.siraj.app.diagnostics

data class DiagnosticReport(
    val reportId: String,
    val appVersion: String,
    val osVersion: String,
    val deviceModel: String,
    val localeTag: String,
    val timezoneId: String,
    val category: String,
    val occurredAtEpochMillis: Long
)
