// Pierre - 101529840

import SwiftUI

struct ContentView: View {

    // Custom colors
    static let orangeTheme = Color(red: 0.95, green: 0.55, blue: 0.10)
    static let creamBackground = Color(red: 1.0, green: 0.98, blue: 0.92)

    var body: some View {
        TabView {
            Text("Browse")
                .tabItem {
                    Label("Browse", systemImage: "square.grid.2x2")
                }

            Text("Products")
                .tabItem {
                    Label("Products", systemImage: "list.bullet")
                }

            Text("Search")
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }

            Text("Add")
                .tabItem {
                    Label("Add", systemImage: "plus.circle")
                }
        }
        .tint(ContentView.orangeTheme)
    }
}
