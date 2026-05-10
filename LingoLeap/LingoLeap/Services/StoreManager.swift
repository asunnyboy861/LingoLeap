import Foundation
import StoreKit

@MainActor
@Observable
final class StoreManager {
    var products: [Product] = []
    var purchasedProductIDs: Set<String> = []
    var isPro: Bool = false

    let monthlyID = "com.zzoutuo.LingoLeap.monthly"
    let yearlyID = "com.zzoutuo.LingoLeap.yearly"
    let lifetimeID = "com.zzoutuo.LingoLeap.lifetime"

    var monthlyProduct: Product? {
        products.first { $0.id == monthlyID }
    }

    var yearlyProduct: Product? {
        products.first { $0.id == yearlyID }
    }

    var lifetimeProduct: Product? {
        products.first { $0.id == lifetimeID }
    }

    func loadProducts() async {
        do {
            let storeProducts = try await Product.products(for: [monthlyID, yearlyID, lifetimeID])
            products = storeProducts
        } catch {
        }
    }

    func purchase(_ product: Product) async -> Bool {
        do {
            let result = try await product.purchase()
            switch result {
            case .success(let verification):
                switch verification {
                case .unverified:
                    return false
                case .verified(let transaction):
                    await updatePurchasedProducts()
                    await transaction.finish()
                    return true
                }
            case .userCancelled:
                return false
            case .pending:
                return false
            @unknown default:
                return false
            }
        } catch {
            return false
        }
    }

    func restorePurchases() async {
        do {
            try await AppStore.sync()
            await updatePurchasedProducts()
        } catch {
        }
    }

    func updatePurchasedProducts() async {
        var purchasedIDs: Set<String> = []
        for await result in Transaction.currentEntitlements {
            if case .verified(let transaction) = result {
                purchasedIDs.insert(transaction.productID)
            }
        }
        purchasedProductIDs = purchasedIDs
        isPro = !purchasedIDs.isEmpty
    }

    func listenForTransactions() async {
        for await result in Transaction.updates {
            if case .verified(let transaction) = result {
                await updatePurchasedProducts()
                await transaction.finish()
            }
        }
    }
}
