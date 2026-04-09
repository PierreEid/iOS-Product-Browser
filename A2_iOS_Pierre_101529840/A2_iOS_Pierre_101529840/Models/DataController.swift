import CoreData
import Foundation

class DataController: ObservableObject {
    let container: NSPersistentContainer

    init() {
        container = NSPersistentContainer(name: "A2_iOS_Pierre_101529840")
        container.loadPersistentStores { description, error in
            if let error = error {
                fatalError("Core Data failed to load: \(error.localizedDescription)")
            }
        }
        seedDataIfNeeded()
    }

    private func seedDataIfNeeded() {
        let context = container.viewContext
        let fetchRequest: NSFetchRequest<Product> = Product.fetchRequest()

        let count = (try? context.count(for: fetchRequest)) ?? 0
        if count > 0 { return }

        let products: [(String, String, String, Double, String)] = [
            ("P001", "Wireless Mouse", "Ergonomic wireless mouse with adjustable DPI settings and long battery life", 29.99, "Logitech"),
            ("P002", "Mechanical Keyboard", "Full-size mechanical keyboard with Cherry MX switches and RGB backlighting", 89.99, "Corsair"),
            ("P003", "USB-C Hub", "7-in-1 USB-C hub with HDMI, USB 3.0, SD card reader and ethernet port", 45.99, "Anker"),
            ("P004", "Webcam HD", "1080p HD webcam with built-in microphone and auto light correction", 59.99, "Logitech"),
            ("P005", "Laptop Stand", "Adjustable aluminum laptop stand with ventilation for cooling", 34.99, "Rain Design"),
            ("P006", "Noise Cancelling Headphones", "Over-ear headphones with active noise cancellation and 30-hour battery", 199.99, "Sony"),
            ("P007", "Portable SSD", "1TB portable solid state drive with USB 3.2 and shock resistant design", 109.99, "Samsung"),
            ("P008", "Monitor Light Bar", "LED monitor light bar with adjustable brightness and color temperature", 49.99, "BenQ"),
            ("P009", "Desk Mat", "Large desk mat with stitched edges and non-slip rubber base", 24.99, "Grovemade"),
            ("P010", "Phone Charger Stand", "3-in-1 wireless charging stand for phone, earbuds and watch", 39.99, "Belkin")
        ]

        for (id, name, desc, price, provider) in products {
            let product = Product(context: context)
            product.productID = id
            product.productName = name
            product.productDescription = desc
            product.productPrice = price
            product.productProvider = provider
        }

        do {
            try context.save()
        } catch {
            print("Failed to seed data: \(error.localizedDescription)")
        }
    }
}
