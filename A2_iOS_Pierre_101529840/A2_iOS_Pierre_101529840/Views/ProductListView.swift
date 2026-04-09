// Pierre - 101529840

import SwiftUI
import CoreData

struct ProductListView: View {
    @Environment(\.managedObjectContext) var moc
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Product.productID, ascending: true)]
    ) var products: FetchedResults<Product>

    var body: some View {
        NavigationStack {
            ZStack {
                ContentView.creamBackground
                    .ignoresSafeArea()

                if products.isEmpty {
                    Text("No products available.")
                        .foregroundColor(.gray)
                } else {
                    List {
                        ForEach(products, id: \.self) { product in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(product.productName ?? "Unknown")
                                    .font(.headline)
                                    .foregroundColor(.primary)
                                Text(product.productDescription ?? "No description")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                    .lineLimit(2)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    .listStyle(.insetGrouped)
                    .scrollContentBackground(.hidden)
                }
            }
            .navigationTitle("All Products")
        }
    }
}
