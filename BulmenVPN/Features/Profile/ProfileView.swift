import SwiftUI

struct ProfileView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Профиль").font(.largeTitle.bold()).foregroundStyle(.white)
            GlassPanel {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Bulmen VPN").font(.title2.bold()).foregroundStyle(BulmenTheme.gold)
                    Text("Подписка и настройки появятся после интеграции аккаунта.").font(.subheadline).foregroundStyle(BulmenTheme.muted)
                }
            }
            Link(destination: URL(string: "https://t.me/derzobi22")!) {
                Label("Купить VPN в Telegram", systemImage: "paperplane.fill").frame(maxWidth: .infinity).padding()
                    .background(BulmenTheme.gold, in: RoundedRectangle(cornerRadius: 15)).foregroundStyle(.black)
            }
            Link(destination: URL(string: "https://t.me/bulmenvpn")!) {
                Label("Поддержка @bulmenvpn", systemImage: "message.fill").frame(maxWidth: .infinity).padding()
                    .background(.white.opacity(0.09), in: RoundedRectangle(cornerRadius: 15)).foregroundStyle(.white)
            }
            Spacer()
        }.padding(22).padding(.top, 12)
    }
}
