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
                        Button(action: { }) {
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
        }
    }
}
