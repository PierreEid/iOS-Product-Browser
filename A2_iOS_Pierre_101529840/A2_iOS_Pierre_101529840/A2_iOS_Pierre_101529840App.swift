// Pierre - 101529840

import SwiftUI

@main
struct A2_iOS_Pierre_101529840App: App {
    @StateObject private var dataController = DataController()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, dataController.container.viewContext)
        }
    }
}
