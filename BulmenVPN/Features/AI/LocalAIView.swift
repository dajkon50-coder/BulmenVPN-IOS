import SwiftUI

struct LocalAIView: View {
    @State private var message = ""
    @State private var messages: [String] = ["Привет! Это Bulmen AI. Локальная модель пока не установлена."]
    var body: some View {
        VStack(spacing: 14) {
            HStack {
                Image(systemName: "sparkles").foregroundStyle(BulmenTheme.gold)
                Text("BULMEN AI").font(.system(size: 20, weight: .black)).tracking(2).foregroundStyle(BulmenTheme.gold)
                Spacer()
                Text("LOCAL").font(.system(size: 10, weight: .bold)).padding(7).background(BulmenTheme.gold.opacity(0.18), in: Capsule()).foregroundStyle(BulmenTheme.gold)
            }
            GlassPanel {
                HStack(spacing: 9) {
                    Circle().fill(.orange).frame(width: 8, height: 8)
                    Text("Локальная модель не подключена").font(.caption).foregroundStyle(BulmenTheme.muted)
                }.frame(maxWidth: .infinity, alignment: .leading)
            }
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(Array(messages.enumerated()), id: \.offset) { _, item in
                        Text(item).font(.body).foregroundStyle(.white).padding(13)
                            .background(BulmenTheme.panel, in: RoundedRectangle(cornerRadius: 16))
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
            }
            HStack {
                TextField("Напиши сообщение…", text: $message, axis: .vertical)
                    .textFieldStyle(.plain).padding(12).background(.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 15))
                    .foregroundStyle(.white)
                Button {
                    guard !message.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
                    messages.append("Запрос сохранён в интерфейсе. Для ответа требуется встроить локальную LLM-модель.")
                    message = ""
                } label: {
                    Image(systemName: "arrow.up").font(.bold).foregroundStyle(.black).padding(13).background(BulmenTheme.gold, in: Circle())
                }
            }
            Text("Без облачного API • Обработка на устройстве после установки модели").font(.system(size: 10)).foregroundStyle(BulmenTheme.muted)
        }.padding(22).padding(.top, 12)
    }
}
