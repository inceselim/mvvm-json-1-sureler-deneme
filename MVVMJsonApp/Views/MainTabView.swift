import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            DuaListView()
                .tabItem {
                    Label("Dualar", systemImage: "hands.sparkles")
                }

            SureListView()
                .tabItem {
                    Label("Sureler", systemImage: "book.closed")
                }

            ElifBeLearningView()
                .tabItem {
                    Label("Elif Be", systemImage: "graduationcap")
                }
        }
        .tint(.teal)
    }
}

#Preview {
    MainTabView()
}
