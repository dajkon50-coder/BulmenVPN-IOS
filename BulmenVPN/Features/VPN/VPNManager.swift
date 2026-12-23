import Foundation
import Combine
import NetworkExtension

@MainActor
final class VPNManager: ObservableObject {
    @Published private(set) var status: NEVPNStatus = .disconnected
    @Published private(set) var message = "VPN ещё не настроен"

    private var manager: NETunnelProviderManager?
    private var statusObserver: NSObjectProtocol?

    init() {
        statusObserver = NotificationCenter.default.addObserver(
            forName: .NEVPNStatusDidChange,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor in self?.refreshStatus() }
        }
        refreshStatus()
    }

    deinit {
        if let statusObserver {
            NotificationCenter.default.removeObserver(statusObserver)
        }
    }

    func loadConfiguration() async {
        do {
            let managers = try await NETunnelProviderManager.loadAllFromPreferences()
            manager = managers.first
            refreshStatus()
            message = manager == nil
                ? "Конфигурация туннеля ещё не установлена"
                : "Конфигурация VPN найдена"
        } catch {
            message = "Не удалось загрузить настройки VPN: \(error.localizedDescription)"
        }
    }

    func connect() async {
        await loadConfiguration()
        guard let manager else {
            message = "Сначала требуется установить и настроить Packet Tunnel Extension"
            return
        }
        do {
            try manager.connection.startVPNTunnel()
            message = "Запрос на подключение отправлен"
        } catch {
            message = "Не удалось запустить VPN: \(error.localizedDescription)"
        }
    }

    func disconnect() {
        manager?.connection.stopVPNTunnel()
        refreshStatus()
    }

    private func refreshStatus() {
        status = manager?.connection.status ?? .disconnected
    }
}
