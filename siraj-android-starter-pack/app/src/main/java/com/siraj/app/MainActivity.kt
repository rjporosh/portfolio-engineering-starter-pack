package com.siraj.app

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent { SirajHome() }
    }
}

@Composable
private fun SirajHome() {
    MaterialTheme {
        Surface(Modifier.fillMaxSize()) {
            Column(Modifier.fillMaxSize().padding(24.dp), verticalArrangement = Arrangement.spacedBy(16.dp)) {
                Text("SIRAJ", style = MaterialTheme.typography.headlineLarge)
                Text("Your Personal Islamic Companion", style = MaterialTheme.typography.titleMedium)
                ElevatedCard {
                    Column(Modifier.padding(20.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Text("Ramadan timetable", style = MaterialTheme.typography.titleLarge)
                        Text("Sehri — not configured")
                        Text("Iftar — not configured")
                        Text("Connect a timetable source or import a timetable to begin.")
                    }
                }
                Text("Offline-first starter • Bangla / English localization planned")
            }
        }
    }
}
