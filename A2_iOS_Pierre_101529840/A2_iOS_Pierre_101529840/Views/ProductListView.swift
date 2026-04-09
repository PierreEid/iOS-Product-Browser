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
                            NavigationLink(destination: ProductDetailView(product: product)) {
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
                    }
                    .listStyle(.insetGrouped)
                    .scrollContentBackground(.hidden)
                }
            }
            .navigationTitle("All Products")
        }
    }
}

struct ProductDetailView: View {
    let product: Product

    var body: some View {
        ZStack {
            ContentView.creamBackground
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Product ID badge
                    Text(product.productID ?? "N/A")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(ContentView.orangeTheme)
                        .cornerRadius(8)

                    Text(product.productName ?? "Unknown")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text(product.productDescription ?? "No description")
                        .font(.body)
                        .foregroundColor(.secondary)

                    Divider()

                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Price")
                                .font(.caption)
                                .foregroundColor(.gray)
                            Text(String(format: "$%.2f", product.productPrice))
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundColor(ContentView.orangeTheme)
                        }

                        Spacer()

                        VStack(alignment: .trailing, spacing: 4) {
                            Text("Provider")
                                .font(.caption)
                                .foregroundColor(.gray)
                            Text(product.productProvider ?? "Unknown")
                                .font(.headline)
                        }
                    }
                }
                .padding(20)
                .background(Color.white)
                .cornerRadius(16)
                .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
                .padding()
            }
        }
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
