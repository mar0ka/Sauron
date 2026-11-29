import SwiftUI

struct NetworkToolView: View {
    @State private var enableRandomIP = false
    @State private var enableVPN = false
    @State private var disableRegionLimits = false
    @State private var stealthMode = true
    @State private var autoConnect = false
    @State private var isConnected = false

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Сетевые настройки")) {
                    Toggle("Enable Random IP", isOn: $enableRandomIP)
                    Toggle("Enable VPN (not work)", isOn: $enableVPN)
                    Toggle("Disable Region Limitations", isOn: $disableRegionLimits)
                }

                Section(header: Text("Безопасность")) {
                    Toggle("Stealth Mode", isOn: $stealthMode)
                    Toggle("Auto-Connect", isOn: $autoConnect)
                }

                Section {
                    Button(action: {
                        isConnected.toggle()
                    }) {
                        Text(isConnected ? "Отключить" : "Подключить")
                            .font(.headline)
                            .frame(maxWidth: .infinity, alignment: .center)
                            .foregroundColor(.white)
                    }
                    .listRowBackground(isConnected ? Color.red : Color.blue)
                }
            }
            .navigationTitle("Панель управления")
        }
    }
}
