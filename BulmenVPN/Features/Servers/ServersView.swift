import SwiftUI

struct ServersView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Все серверы").font(.largeTitle.bold()).foregroundStyle(.white)
            Text("Список появится после подключения парсера подписок.").font(.subheadline).foregroundStyle(BulmenTheme.muted)
            GlassPanel { Label("Импорт подписки", systemImage: "doc.on.clipboard").foregroundStyle(BulmenTheme.gold) }
            Spacer()
        }.padding(22).padding(.top, 12)
    }
}
