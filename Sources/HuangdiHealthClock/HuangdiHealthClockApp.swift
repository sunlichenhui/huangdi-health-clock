import HuangdiHealthClockCore
import ServiceManagement
import SwiftUI
import UserNotifications

@MainActor
final class ClockState: ObservableObject {
    @Published private(set) var now = Date()
    @Published var notificationStatus: UNAuthorizationStatus = .notDetermined

    private var timer: Timer?
    private var lastNotificationDate: Date?

    var currentPeriod: HealthPeriod {
        HealthClock.period(for: now)
    }

    var menuBarTitle: String {
        currentPeriod.name
    }

    init() {
        timer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { [weak self] _ in
            Task { @MainActor in
                self?.now = Date()
            }
        }

        Task {
            await refreshNotificationStatus()
        }
    }

    func refreshNotificationStatus() async {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        notificationStatus = settings.authorizationStatus
    }

    func requestNotificationPermission() async {
        _ = try? await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound])
        await refreshNotificationStatus()
    }

    func sendReminderIfNeeded(isEnabled: Bool, intervalMinutes: Int) {
        guard isEnabled, notificationStatus == .authorized else { return }

        if let lastNotificationDate,
           now.timeIntervalSince(lastNotificationDate) < TimeInterval(intervalMinutes * 60) {
            return
        }

        let period = currentPeriod
        let content = UNMutableNotificationContent()
        content.title = "\(period.name) · \(period.meridian)"
        content.body = period.reminder
        content.sound = .default

        let request = UNNotificationRequest(
            identifier: "huangdi-health-clock-\(period.id)-\(Int(now.timeIntervalSince1970))",
            content: content,
            trigger: nil
        )

        UNUserNotificationCenter.current().add(request)
        lastNotificationDate = now
    }
}

@main
struct HuangdiHealthClockApp: App {
    @StateObject private var clockState = ClockState()
    @AppStorage("remindersEnabled") private var remindersEnabled = false
    @AppStorage("reminderIntervalMinutes") private var reminderIntervalMinutes = 60
    @AppStorage("launchAtLogin") private var launchAtLogin = false
    @State private var launchAtLoginError: String?

    var body: some Scene {
        MenuBarExtra {
            PeriodView(
                period: clockState.currentPeriod,
                now: clockState.now,
                remindersEnabled: $remindersEnabled,
                reminderIntervalMinutes: $reminderIntervalMinutes,
                launchAtLogin: launchAtLoginBinding,
                notificationStatus: clockState.notificationStatus,
                launchAtLoginError: launchAtLoginError,
                requestNotificationPermission: {
                    Task {
                        await clockState.requestNotificationPermission()
                    }
                }
            )
            .onAppear {
                Task {
                    await clockState.refreshNotificationStatus()
                }
            }
            .onChange(of: remindersEnabled) { isEnabled in
                if isEnabled {
                    Task {
                        await clockState.requestNotificationPermission()
                        clockState.sendReminderIfNeeded(
                            isEnabled: remindersEnabled,
                            intervalMinutes: reminderIntervalMinutes
                        )
                    }
                }
            }
            .onChange(of: clockState.now) { _ in
                clockState.sendReminderIfNeeded(
                    isEnabled: remindersEnabled,
                    intervalMinutes: reminderIntervalMinutes
                )
            }
        } label: {
            Text(clockState.menuBarTitle)
        }
        .menuBarExtraStyle(.window)
    }

    private var launchAtLoginBinding: Binding<Bool> {
        Binding(
            get: { launchAtLogin },
            set: { newValue in
                do {
                    if newValue {
                        try SMAppService.mainApp.register()
                    } else {
                        try SMAppService.mainApp.unregister()
                    }

                    launchAtLogin = newValue
                    launchAtLoginError = nil
                } catch {
                    launchAtLogin = false
                    launchAtLoginError = "开机启动需要在打包后的 App 中启用。"
                }
            }
        )
    }
}

struct PeriodView: View {
    let period: HealthPeriod
    let now: Date
    @Binding var remindersEnabled: Bool
    @Binding var reminderIntervalMinutes: Int
    @Binding var launchAtLogin: Bool
    let notificationStatus: UNAuthorizationStatus
    let launchAtLoginError: String?
    let requestNotificationPermission: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            header

            Divider()

            InfoRow(title: "脏腑 / 经络", value: period.meridian)
            ActionSection(title: "宜", items: period.recommended)
            ActionSection(title: "忌", items: period.avoided)

            Text(period.reminder)
                .font(.callout)
                .foregroundStyle(.primary)
                .padding(10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.accentColor.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 8))

            Text("仅作传统文化与生活方式提醒，不构成医疗诊断、治疗或用药建议。")
                .font(.caption)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            Divider()

            settings
        }
        .padding(18)
        .frame(width: 360)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(alignment: .firstTextBaseline) {
                Text(period.name)
                    .font(.title2.weight(.semibold))

                Spacer()

                Text(now, style: .time)
                    .font(.callout.monospacedDigit())
                    .foregroundStyle(.secondary)
            }

            Text(period.modernTimeRange)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private var settings: some View {
        VStack(alignment: .leading, spacing: 12) {
            Toggle("时辰提醒", isOn: $remindersEnabled)

            Picker("提醒频率", selection: $reminderIntervalMinutes) {
                Text("30 分钟").tag(30)
                Text("60 分钟").tag(60)
                Text("120 分钟").tag(120)
            }
            .pickerStyle(.segmented)
            .disabled(!remindersEnabled)

            if remindersEnabled && notificationStatus != .authorized {
                Button("允许系统通知") {
                    requestNotificationPermission()
                }
            }

            Toggle("开机启动", isOn: $launchAtLogin)

            if let launchAtLoginError {
                Text(launchAtLoginError)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Button("退出") {
                NSApplication.shared.terminate(nil)
            }
            .keyboardShortcut("q")
        }
    }
}

struct InfoRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .font(.caption.weight(.medium))
                .foregroundStyle(.secondary)
                .frame(width: 72, alignment: .leading)

            Text(value)
                .font(.body)
        }
    }
}

struct ActionSection: View {
    let title: String
    let items: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption.weight(.medium))
                .foregroundStyle(.secondary)

            ForEach(items, id: \.self) { item in
                HStack(alignment: .top, spacing: 8) {
                    Circle()
                        .fill(Color.accentColor)
                        .frame(width: 5, height: 5)
                        .padding(.top, 7)

                    Text(item)
                        .font(.body)
                }
            }
        }
    }
}
