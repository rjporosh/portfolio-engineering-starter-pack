import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 18) {
                Text("SIRAJ").font(.largeTitle.bold())
                Text("Your Personal Islamic Companion").font(.title3)
                GroupBox("Ramadan timetable") {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Sehri — not configured")
                        Text("Iftar — not configured")
                        Text("Connect a timetable source or import a timetable to begin.")
                    }.frame(maxWidth: .infinity, alignment: .leading)
                }
                Text("Offline-first starter • Bangla / English localization planned")
                    .font(.footnote).foregroundStyle(.secondary)
                Spacer()
            }.padding().navigationTitle("Home")
        }
    }
}
