# A2_iOS_Pierre_101529840

## iOS Lab Assignment 2 – Product Management App

A SwiftUI-based iOS application for managing a product catalog, built with Core Data for persistent storage.

### Features

- **Browse Products**: Card-style product viewer with previous/next navigation
- **Product List**: Scrollable list of all products with detail view
- **Search**: Search products by name or description with real-time results
- **Add Product**: Form to add new products with input validation

### Tech Stack

- **SwiftUI** – Declarative UI framework
- **Core Data** – Local persistent storage
- **MVVM-inspired** architecture with `@FetchRequest` and `@Environment`

### Data Model

Each `Product` entity contains:
| Field | Type |
|---|---|
| `productID` | String |
| `productName` | String |
| `productDescription` | String |
| `productPrice` | Double |
| `productProvider` | String |

### Requirements

- iOS 17.0+
- Xcode 15.4+
- Swift 5.0

### Author

**Pierre** – Student ID: 101529840
