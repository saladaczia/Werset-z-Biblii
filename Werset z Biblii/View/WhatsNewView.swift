import SwiftUI

struct WhatsNewView: View {
    @ObservedObject var updates: UpdateNoticeStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 26) {
                VStack(alignment: .leading, spacing: 12) {
                    Image(systemName: "book.closed.fill")
                        .font(.system(size: 30))
                        .foregroundStyle(Color.accentColor)
                        .padding(16)
                        .background(Color.accentColor.opacity(0.12), in: RoundedRectangle(cornerRadius: 20))
                    Text("Co nowego\nw Wersecie z Biblii")
                        .font(.largeTitle.bold())
                        .fixedSize(horizontal: false, vertical: true)
                    Text("Kolejne dni ze Słowem i osobistą refleksją. Przygotowaliśmy nowe rozważania na nadchodzące miesiące.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                VStack(alignment: .leading, spacing: 24) {
                    feature("212 nowych rozważań", icon: "book.closed", text: "Dodaliśmy codzienne wersety i refleksje od 1 grudnia 2026 do 30 czerwca 2027, w znanym Ci, osobistym tonie zapraszającym do bliskości z Jezusem.")
                    feature("Nowe słowo każdego dnia", icon: "calendar", text: "Otwórz aplikację, aby przeczytać rozważanie na dziś. Kolejne wpisy odsłaniają się w swoim dniu — także w widżecie na ekranie głównym.")
                    feature("Twoje ulubione zostają", icon: "heart", text: "Dotychczasowe rozważania i zapisane ulubione pozostają bez zmian. Do nowych refleksji również możesz wracać i udostępniać je jako zdjęcie.")
                }
                Text("Wersja \(updates.version)")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
            .padding(24)
        }
        .safeAreaInset(edge: .bottom) {
            Button(action: updates.dismiss) {
                Text("Przejdź do refleksji")
                    .font(.headline)
                    .frame(maxWidth: .infinity, minHeight: 48)
            }
            .buttonStyle(.borderedProminent)
            .tint(Color.accentColor)
            .foregroundStyle(.black)
            .padding(20)
            .background(.regularMaterial)
        }
        .onAppear { updates.markPresented() }
    }

    private func feature(_ title: String, icon: String, text: String) -> some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 23))
                .foregroundStyle(Color.accentColor)
                .frame(width: 30, height: 30)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 6) {
                Text(title).font(.headline)
                Text(text).font(.subheadline).foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}
