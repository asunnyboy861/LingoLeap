import SwiftUI
import StoreKit

@MainActor
@Observable
final class PaywallViewModel {
    var storeManager = StoreManager()
    var selectedPlan: String = "yearly"
    var isPurchasing = false

    func purchase() async -> Bool {
        isPurchasing = true
        defer { isPurchasing = false }

        guard let product = selectedProduct else { return false }
        return await storeManager.purchase(product)
    }

    private var selectedProduct: Product? {
        switch selectedPlan {
        case "monthly": return storeManager.monthlyProduct
        case "yearly": return storeManager.yearlyProduct
        case "lifetime": return storeManager.lifetimeProduct
        default: return storeManager.yearlyProduct
        }
    }
}
