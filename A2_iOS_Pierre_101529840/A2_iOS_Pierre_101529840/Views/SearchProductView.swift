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
                    Button(action: performSearch) {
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

                    // Results
                    if searchResults.isEmpty && !searchText.isEmpty {
                        Spacer()
                        Text("No products found.")
                            .foregroundColor(.gray)
                        Spacer()
                    } else if searchResults.isEmpty {
                        Spacer()
                        VStack(spacing: 8) {
                            Image(systemName: "magnifyingglass")
                                .font(.system(size: 40))
                                .foregroundColor(ContentView.orangeTheme.opacity(0.5))
                            Text("Search for products")
                                .foregroundColor(.gray)
                        }
                        Spacer()
                    } else {
                        List {
                            ForEach(searchResults, id: \.self) { product in
                                NavigationLink(destination: ProductDetailView(product: product)) {
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(product.productName ?? "Unknown")
                                            .font(.headline)
                                            .foregroundColor(.primary)
                                        Text(product.productDescription ?? "No description")
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                            .lineLimit(2)
                                        Text(String(format: "$%.2f", product.productPrice))
                                            .font(.subheadline)
                                            .fontWeight(.semibold)
                                            .foregroundColor(ContentView.orangeTheme)
                                    }
                                    .padding(.vertical, 4)
                                }
                            }
                        }
                        .listStyle(.insetGrouped)
                        .scrollContentBackground(.hidden)
                    }
                }
            }
            .navigationTitle("Search")
        }
    }

    private func performSearch() {
        guard !searchText.trimmingCharacters(in: .whitespaces).isEmpty else {
            searchResults = []
            return
        }

        let request: NSFetchRequest<Product> = Product.fetchRequest()
        let namePredicate = NSPredicate(format: "productName CONTAINS[cd] %@", searchText)
        let descPredicate = NSPredicate(format: "productDescription CONTAINS[cd] %@", searchText)
        request.predicate = NSCompoundPredicate(orPredicateWithSubpredicates: [namePredicate, descPredicate])
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Product.productName, ascending: true)]

        do {
            searchResults = try moc.fetch(request)
        } catch {
            print("Search failed: \(error.localizedDescription)")
            searchResults = []
        }
    }
}
