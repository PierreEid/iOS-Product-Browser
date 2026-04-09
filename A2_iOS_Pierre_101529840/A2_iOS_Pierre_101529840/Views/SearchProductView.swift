// Pierre - 101529840

import SwiftUI
import CoreData

struct SearchProductView: View {
    @Environment(\.managedObjectContext) var moc
    @State private var searchText = ""
    @State private var searchResults: [Product] = []

    var body: some View {
        NavigationStack {
            ZStack {
                ContentView.creamBackground
                    .ignoresSafeArea()

                VStack {
                    // Search bar
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search by name or description", text: $searchText)
                            .textFieldStyle(.plain)
                            .autocorrectionDisabled()
                        if !searchText.isEmpty {
                            Button(action: {
                                searchText = ""
                                searchResults = []
                            }) {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding(12)
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
                    .padding(.horizontal)
                    .padding(.top, 8)

                    // Search button
                    Button(action: { }) {
                        Text("Search")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(ContentView.orangeTheme)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    .padding(.top, 4)

                    Spacer()
                    VStack(spacing: 8) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 40))
                            .foregroundColor(ContentView.orangeTheme.opacity(0.5))
                        Text("Search for products")
                            .foregroundColor(.gray)
                    }
                    Spacer()
                }
            }
            .navigationTitle("Search")
        }
    }
}
