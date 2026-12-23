import SwiftUI
import UIKit

struct HomeView: View {
    @State private var isConnected = false
    @State private var showStatus = false

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Button {} label: {
                    Image(systemName: "line.3.horizontal").font(.title3).foregroundStyle(BulmenTheme.gold)
                        .padding(11).background(.white.opacity(0.08), in: Circle())
                }
                Spacer()
                Text("BULMEN VPN").font(.system(size: 15, weight: .black, design: .rounded)).tracking(3).foregroundStyle(BulmenTheme.gold)
                Spacer()
                Button { openPurchase() } label: {
                    Label("Купить VPN", systemImage: "crown.fill")
                        .font(.system(size: 11, weight: .bold)).foregroundStyle(.black)
                        .padding(.horizontal, 12).padding(.vertical, 9)
                        .background(BulmenTheme.gold, in: Capsule())
                }
            }
            HStack(spacing: 7) {
                Circle().fill(isConnected ? .green : .orange).frame(width: 7, height: 7)
                Text(isConnected ? "Защищённое соединение" : "VPN не подключён")
                    .font(.system(size: 13, weight: .medium)).foregroundStyle(isConnected ? .green : BulmenTheme.muted)
            }
            Text(isConnected ? "00:00:01" : "00:00:00")
                .font(.system(size: 43, weight: .light, design: .rounded)).monospacedDigit().foregroundStyle(.white)
            HStack(spacing: 12) {
                speedCard("↓", "— Mbps", "Download")
                speedCard("↑", "— Mbps", "Upload")
            }
            Button {
                showStatus = true
            } label: {
                ZStack {
                    Circle().fill(BulmenTheme.gold.opacity(0.12)).frame(width: 190, height: 190)
                    Circle().stroke(BulmenTheme.gold.opacity(0.28), lineWidth: 16).frame(width: 174, height: 174).blur(radius: 13)
                    Circle().stroke(LinearGradient(colors: [.white.opacity(0.9), BulmenTheme.gold, BulmenTheme.gold.opacity(0.5)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 4).frame(width: 156, height: 156)
                    Image(systemName: "power").font(.system(size: 60, weight: .light)).foregroundStyle(.white).shadow(color: BulmenTheme.gold, radius: 16)
                }
            }
            .padding(.vertical, 4)
            GlassPanel {
                HStack(spacing: 12) {
                    Text("🇵🇱").font(.system(size: 30))
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Выберите сервер").font(.system(size: 15, weight: .semibold)).foregroundStyle(.white)
                        Text("IP — • Пинг — ms").font(.system(size: 11)).foregroundStyle(BulmenTheme.muted)
                    }
                    Spacer()
                    Image(systemName: "chevron.right").foregroundStyle(.white.opacity(0.65))
                }
            }
            Text("VLESS  •  TCP  •  gRPC  •  XHTTP").font(.system(size: 10, weight: .medium)).tracking(1.2).foregroundStyle(BulmenTheme.gold.opacity(0.85))
            Spacer(minLength: 70)
        }
        .padding(.horizontal, 22).padding(.top, 10)
        .alert("VPN-движок ещё не подключён", isPresented: $showStatus) {
            Button("Понятно", role: .cancel) {}
        } message: {
            Text("Это пока интерфейс. Реальное VPN-соединение появится после интеграции iOS Packet Tunnel и проверки на устройстве.")
        }
    }

    private func speedCard(_ icon: String, _ value: String, _ title: String) -> some View {
        GlassPanel {
            VStack(alignment: .leading, spacing: 6) {
                Text("\(icon)  \(value)").font(.system(size: 17, weight: .bold)).foregroundStyle(.white)
                Text(title).font(.system(size: 12)).foregroundStyle(BulmenTheme.muted)
            }.frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private func openPurchase() {
        guard let url = URL(string: "https://t.me/derzobi22") else { return }
        UIApplication.shared.open(url)
    }
}
