// Pierre - 101529840

import SwiftUI
import CoreData

struct ProductBrowseView: View {
    @Environment(\.managedObjectContext) var moc
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Product.productID, ascending: true)]
    ) var products: FetchedResults<Product>

    @State private var currentIndex = 0

    var body: some View {
        NavigationStack {
            ZStack {
                ContentView.creamBackground
                    .ignoresSafeArea()

                if products.isEmpty {
                    Text("No products available.")
                        .foregroundColor(.gray)
                } else {
                    VStack(spacing: 20) {
                        Spacer()

                        // Product card
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text(products[currentIndex].productID ?? "N/A")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .background(ContentView.orangeTheme)
                                    .cornerRadius(8)

                                Spacer()

                                Text("\(currentIndex + 1) of \(products.count)")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }

                            Text(products[currentIndex].productName ?? "Unknown")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.primary)

                            Text(products[currentIndex].productDescription ?? "No description")
                                .font(.body)
                                .foregroundColor(.secondary)
                                .fixedSize(horizontal: false, vertical: true)

                            Divider()

                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Price")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                    Text(String(format: "$%.2f", products[currentIndex].productPrice))
                                        .font(.title3)
                                        .fontWeight(.semibold)
                                        .foregroundColor(ContentView.orangeTheme)
                                }

                                Spacer()

                                VStack(alignment: .trailing, spacing: 4) {
                                    Text("Provider")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                    Text(products[currentIndex].productProvider ?? "Unknown")
                                        .font(.subheadline)
                                        .fontWeight(.medium)
                                }
                            }
                        }
                        .padding(20)
                        .background(Color.white)
                        .cornerRadius(16)
                        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
                        .padding(.horizontal)

                        Spacer()

                        // Navigation buttons
                        HStack(spacing: 20) {
                            Button(action: {
                                if currentIndex > 0 {
                                    currentIndex -= 1
                                }
                            }) {
                                HStack {
                                    Image(systemName: "chevron.left")
                                    Text("Previous")
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(currentIndex > 0 ? ContentView.orangeTheme : Color.gray.opacity(0.3))
                                .foregroundColor(currentIndex > 0 ? .white : .gray)
                                .cornerRadius(12)
                            }
                            .disabled(currentIndex == 0)

                            Button(action: {
                                if currentIndex < products.count - 1 {
                                    currentIndex += 1
                                }
                            }) {
                                HStack {
                                    Text("Next")
                                    Image(systemName: "chevron.right")
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(currentIndex < products.count - 1 ? ContentView.orangeTheme : Color.gray.opacity(0.3))
                                .foregroundColor(currentIndex < products.count - 1 ? .white : .gray)
                                .cornerRadius(12)
                            }
                            .disabled(currentIndex >= products.count - 1)
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 20)
                    }
                }
            }
            .navigationTitle("Browse Products")
            .onChange(of: products.count) {
                if currentIndex >= products.count && products.count > 0 {
                    currentIndex = products.count - 1
                }
            }
        }
    }
}
