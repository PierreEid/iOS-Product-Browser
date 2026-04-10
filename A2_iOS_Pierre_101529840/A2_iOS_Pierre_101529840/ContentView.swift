// Pierre - 101529840

import SwiftUI

struct ContentView: View {

    // Custom colors
    static let orangeTheme = Color(red: 0.95, green: 0.55, blue: 0.10)
    static let creamBackground = Color(red: 1.0, green: 0.98, blue: 0.92)

    var body: some View {
        TabView {
            ProductBrowseView()
                .tabItem {
                    Label("Browse", systemImage: "square.grid.2x2")
                }

            ProductListView()
                .tabItem {
                    Label("Products", systemImage: "list.bullet")
                }

            SearchProductView()
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }

            AddProductView()
                .tabItem {
                    Label("Add", systemImage: "plus.circle")
                }
        }
        .tint(ContentView.orangeTheme)
    }
}
