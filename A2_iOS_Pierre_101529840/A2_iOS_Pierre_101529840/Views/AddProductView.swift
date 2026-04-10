// Pierre - 101529840

import SwiftUI
import CoreData

struct AddProductView: View {
    @Environment(\.managedObjectContext) var moc

    @State private var productID = ""
    @State private var productName = ""
    @State private var productDescription = ""
    @State private var productPrice = ""
    @State private var productProvider = ""
    @State private var showAlert = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""

    var body: some View {
        NavigationStack {
            ZStack {
                ContentView.creamBackground
                    .ignoresSafeArea()

                Form {
                    Section(header: Text("Product Information")) {
                        TextField("Product ID", text: $productID)
                            .autocorrectionDisabled()
                        TextField("Product Name", text: $productName)
                        TextField("Product Description", text: $productDescription)
                        TextField("Product Price", text: $productPrice)
                            .keyboardType(.decimalPad)
                        TextField("Product Provider", text: $productProvider)
                    }

                    Section {
                        Button(action: saveProduct) {
                            HStack {
                                Spacer()
                                Text("Add Product")
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                                Spacer()
                            }
                            .padding(.vertical, 4)
                        }
                        .listRowBackground(ContentView.orangeTheme)
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Add Product")
            .alert(alertTitle, isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(alertMessage)
            }
        }
    }

    private func saveProduct() {
        // Validate fields
        guard !productID.trimmingCharacters(in: .whitespaces).isEmpty,
              !productName.trimmingCharacters(in: .whitespaces).isEmpty,
              !productDescription.trimmingCharacters(in: .whitespaces).isEmpty,
              !productPrice.trimmingCharacters(in: .whitespaces).isEmpty,
              !productProvider.trimmingCharacters(in: .whitespaces).isEmpty else {
            alertTitle = "Missing Fields"
            alertMessage = "Please fill in all fields before adding a product."
            showAlert = true
            return
        }

        guard let price = Double(productPrice) else {
            alertTitle = "Invalid Price"
            alertMessage = "Please enter a valid number for the price."
            showAlert = true
            return
        }

        let product = Product(context: moc)
        product.productID = productID.trimmingCharacters(in: .whitespaces)
        product.productName = productName.trimmingCharacters(in: .whitespaces)
        product.productDescription = productDescription.trimmingCharacters(in: .whitespaces)
        product.productPrice = price
        product.productProvider = productProvider.trimmingCharacters(in: .whitespaces)

        do {
            try moc.save()
            alertTitle = "Success"
            alertMessage = "\(productName) has been added."
            showAlert = true
            clearFields()
        } catch {
            alertTitle = "Error"
            alertMessage = "Failed to save product: \(error.localizedDescription)"
            showAlert = true
        }
    }

    private func clearFields() {
        productID = ""
        productName = ""
        productDescription = ""
        productPrice = ""
        productProvider = ""
    }
}
