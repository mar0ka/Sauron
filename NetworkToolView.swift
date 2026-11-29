import SwiftUI

struct NetworkToolView: View {
    // UI demo state only — these switches do not change real device settings.
    @State private var enableRandomIP = false
    @State private var enableVPN = false
    @State private var disableRegionLimits = false
    @State private var deleteWiFiPasswords = false
    @State private var enable5GRussia = false
    @State private var enable5GUnsupported = false
    @State private var enableARP = false
    @State private var enableDNS = false
    @State private var enableWiFiFingerprinting = false
    @State private var enableMITMShield = false

    @State private var stealthMode = true
    @State private var autoConnect = false

    @State private var lastAction = "Ready"
    @State private var isConnected = false

    var body: some View {
        NavigationStack {
            ZStack {
                background

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 26) {
                        header

                        settingsSection("Сетевые настройки", subtitle: "Network controls", icon: "network") {
                            GlassToggleRow(title: "Enable Random IP", icon: "arrow.triangle.2.circlepath", isOn: $enableRandomIP)
                            GlassToggleRow(title: "Enable VPN", detail: "only iOS 27.0–27.0.1", icon: "lock.shield", isOn: $enableVPN)
                            GlassToggleRow(title: "Disable Region Limitations", icon: "globe", isOn: $disableRegionLimits)
                            GlassToggleRow(title: "Delete passwords from WiFi", icon: "wifi.slash", isOn: $deleteWiFiPasswords)
                            GlassToggleRow(title: "Enable 5G in Russia", detail: "YOU RISK!", icon: "antenna.radiowaves.left.and.right", isOn: $enable5GRussia)
                            GlassToggleRow(title: "Enable 5G on unsupported devices", icon: "5g", isOn: $enable5GUnsupported)
                            GlassToggleRow(title: "Enable ARP (LNS)", icon: "point.3.connected.trianglepath.dotted", isOn: $enableARP)
                            GlassToggleRow(title: "Enable DNS", detail: "only iOS 27.0–27.0.1", icon: "server.rack", isOn: $enableDNS)
                            GlassToggleRow(title: "Enable WiFi Fingerprinting", icon: "fingerprint", isOn: $enableWiFiFingerprinting)
                            GlassToggleRow(title: "Enable MITM", detail: "public network shield?", icon: "shield.lefthalf.filled", isOn: $enableMITMShield)
                        }

                        settingsSection("Безопасность", subtitle: "Privacy & protection", icon: "shield.lefthalf.filled") {
                            GlassToggleRow(title: "Stealth Mode", icon: "eye.slash", isOn: $stealthMode)
                            GlassToggleRow(title: "Auto-Connect", icon: "bolt.horizontal.circle", isOn: $autoConnect)
                            GlassActionRow(title: "Check Network Security", icon: "checkmark.shield") {
                                lastAction = "Security check (visual demo)"
                            }
                            GlassActionRow(title: "View Security Report", icon: "doc.text.magnifyingglass") {
                                lastAction = "Security report (visual demo)"
                            }
                            GlassActionRow(title: "Reset Network Preferences", icon: "arrow.counterclockwise", isDestructive: true) {
                                resetSwitches()
                                lastAction = "Switches reset"
                            }
                        }

                        settingsSection("Диагностика", subtitle: "Tools & status", icon: "waveform.path") {
                            GlassActionRow(title: "Scan Network", icon: "dot.radiowaves.left.and.right") {
                                lastAction = "Network scan (visual demo)"
                            }
                            GlassActionRow(title: "Refresh IP Information", icon: "arrow.clockwise") {
                                lastAction = "IP information refreshed (visual demo)"
                            }
                            GlassActionRow(title: "View Connection Details", icon: "info.circle") {
                                lastAction = "Connection details (visual demo)"
                            }
                            GlassActionRow(title: "Run DNS Check", icon: "server.rack") {
                                lastAction = "DNS check (visual demo)"
                            }
                        }

                        connectionCard
                        footerNote
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 18)
                    .padding(.bottom, 36)
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }

    private var background: some View {
        ZStack {
            Color(red: 0.025, green: 0.03, blue: 0.045)
            RadialGradient(
                colors: [Color.cyan.opacity(0.13), .clear],
                center: .topTrailing,
                startRadius: 10,
                endRadius: 440
            )
            RadialGradient(
                colors: [Color.blue.opacity(0.10), .clear],
                center: .bottomLeading,
                startRadius: 0,
                endRadius: 380
            )
        }
        .ignoresSafeArea()
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack(spacing: 10) {
                Image(systemName: "network.badge.shield.half.filled")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(.cyan)
                Text("SAURON")
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .tracking(2.4)
                    .foregroundStyle(.white.opacity(0.72))
                Spacer()
                Circle()
                    .fill(Color.green)
                    .frame(width: 7, height: 7)
                Text("LOCAL UI")
                    .font(.system(size: 10, weight: .bold, design: .rounded))
                    .tracking(1.2)
                    .foregroundStyle(.white.opacity(0.5))
            }

            Text("Панель управления")
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .minimumScaleFactor(0.8)
                .lineLimit(1)

            Text("Network configuration & diagnostics")
                .font(.system(size: 14))
                .foregroundStyle(.white.opacity(0.52))
        }
        .padding(.top, 12)
    }

    private func settingsSection<Content: View>(
        _ title: String,
        subtitle: String,
        icon: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .center, spacing: 9) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.cyan)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title.uppercased())
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .tracking(1.2)
                        .foregroundStyle(.white.opacity(0.82))
                    Text(subtitle)
                        .font(.system(size: 11))
                        .foregroundStyle(.white.opacity(0.42))
                }
            }

            VStack(spacing: 0) {
                content()
            }
            .padding(.horizontal, 15)
            .padding(.vertical, 5)
            .liquidGlassCard(cornerRadius: 25)
        }
    }

    private var connectionCard: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Connection")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(.white)
                    Text(lastAction)
                        .font(.system(size: 12))
                        .foregroundStyle(.white.opacity(0.48))
                        .lineLimit(2)
                }
                Spacer()
                Image(systemName: isConnected ? "checkmark.circle.fill" : "circle.dashed")
                    .font(.system(size: 25))
                    .foregroundStyle(isConnected ? .green : .white.opacity(0.45))
            }

            Button {
                isConnected.toggle()
                lastAction = isConnected ? "Connected (visual demo)" : "Disconnected (visual demo)"
            } label: {
                HStack(spacing: 9) {
                    Image(systemName: isConnected ? "xmark.circle" : "bolt.fill")
                    Text(isConnected ? "Disconnect" : "Connect")
                }
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(
                    LinearGradient(
                        colors: isConnected
                            ? [Color.red.opacity(0.85), Color.red.opacity(0.58)]
                            : [Color.cyan.opacity(0.9), Color.blue.opacity(0.78)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    in: RoundedRectangle(cornerRadius: 16, style: .continuous)
                )
            }
            .buttonStyle(.plain)
        }
        .padding(18)
        .liquidGlassCard(cornerRadius: 25)
    }

    private var footerNote: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "info.circle")
            Text("Demo interface only. Switches and actions do not modify real Wi-Fi, VPN, DNS, cellular or security settings.")
        }
        .font(.system(size: 11))
        .foregroundStyle(.white.opacity(0.42))
        .padding(.horizontal, 3)
    }

    private func resetSwitches() {
        enableRandomIP = false
        enableVPN = false
        disableRegionLimits = false
        deleteWiFiPasswords = false
        enable5GRussia = false
        enable5GUnsupported = false
        enableARP = false
        enableDNS = false
        enableWiFiFingerprinting = false
        enableMITMShield = false
        stealthMode = false
        autoConnect = false
    }
}

private struct GlassToggleRow: View {
    let title: String
    var detail: String? = nil
    let icon: String
    @Binding var isOn: Bool

    var body: some View {
        Toggle(isOn: $isOn) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(isOn ? .cyan : .white.opacity(0.7))
                    .frame(width: 24)
                VStack(alignment: .leading, spacing: 3) {
                    Text(title)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.white.opacity(0.94))
                    if let detail {
                        Text(detail)
                            .font(.system(size: 11, weight: .medium))
                            .foregroundStyle(detail.contains("RISK") ? .orange : .white.opacity(0.42))
                    }
                }
            }
        }
        .tint(.green)
        .padding(.vertical, 10)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(.white.opacity(0.075))
                .frame(height: 0.5)
                .padding(.leading, 36)
        }
    }
}

private struct GlassActionRow: View {
    let title: String
    let icon: String
    var isDestructive = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(isDestructive ? .red.opacity(0.9) : .cyan)
                    .frame(width: 24)
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(isDestructive ? .red.opacity(0.9) : .white.opacity(0.94))
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.3))
            }
            .contentShape(Rectangle())
            .padding(.vertical, 14)
        }
        .buttonStyle(.plain)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(.white.opacity(0.075))
                .frame(height: 0.5)
                .padding(.leading, 36)
        }
    }
}

private extension View {
    @ViewBuilder
    func liquidGlassCard(cornerRadius: CGFloat) -> some View {
        if #available(iOS 26.0, *) {
            self
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                .glassEffect(.regular, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                .overlay {
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .strokeBorder(.white.opacity(0.13), lineWidth: 0.8)
                }
        } else {
            self
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                .overlay {
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .strokeBorder(.white.opacity(0.12), lineWidth: 0.8)
                }
        }
    }
}

#Preview {
    NetworkToolView()
}
