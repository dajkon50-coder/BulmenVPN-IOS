import SwiftUI

enum BulmenTab: String, CaseIterable {
    case home = "Главная"
    case servers = "Серверы"
    case ai = "Bulmen AI"
    case profile = "Профиль"

    var symbol: String {
        switch self {
        case .home: return "house.fill"
        case .servers: return "globe.europe.africa"
        case .ai: return "sparkles"
        case .profile: return "person.crop.circle"
        }
    }
}

struct RootView: View {
    @State private var selectedTab: BulmenTab = .home

    var body: some View {
        ZStack {
            BulmenBackground()
            Group {
                switch selectedTab {
                case .home: HomeView()
                case .servers: ServersView()
                case .ai: LocalAIView()
                case .profile: ProfileView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            VStack {
                Spacer()
                HStack(spacing: 0) {
                    ForEach(BulmenTab.allCases, id: \.self) { tab in
                        Button { selectedTab = tab } label: {
                            VStack(spacing: 5) {
                                Image(systemName: tab.symbol).font(.system(size: 19, weight: .semibold))
                                Text(tab.rawValue).font(.system(size: 10, weight: .medium))
                            }
                            .foregroundStyle(selectedTab == tab ? BulmenTheme.gold : .white.opacity(0.65))
                            .frame(maxWidth: .infinity)
                            .padding(.top, 12).padding(.bottom, 8)
                        }
                    }
                }
                .background(.ultraThinMaterial)
                .overlay(alignment: .top) { Rectangle().fill(BulmenTheme.gold.opacity(0.25)).frame(height: 0.5) }
            }
            .ignoresSafeArea(edges: .bottom)
        }
        .tint(BulmenTheme.gold)
    }
}

struct BulmenBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.10, green: 0.075, blue: 0.025), .black, Color(red: 0.015, green: 0.035, blue: 0.07)], startPoint: .topLeading, endPoint: .bottomTrailing)
            RadialGradient(colors: [BulmenTheme.gold.opacity(0.22), .clear], center: .top, startRadius: 10, endRadius: 430)
            RadialGradient(colors: [Color.cyan.opacity(0.14), .clear], center: .bottomLeading, startRadius: 5, endRadius: 280)
        }
        .ignoresSafeArea()
    }
}

enum BulmenTheme {
    static let gold = Color(red: 1.0, green: 0.77, blue: 0.25)
    static let panel = Color.white.opacity(0.075)
    static let muted = Color.white.opacity(0.62)
}

struct GlassPanel<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        content.padding(16)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 22).stroke(.white.opacity(0.13), lineWidth: 1))
    }
}
