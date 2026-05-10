import SwiftUI
import StoreKit

struct PaywallView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = PaywallViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    headerSection

                    featureComparison

                    planSelector

                    purchaseButton

                    restoreButton

                    disclaimer
                }
                .padding(20)
            }
            .navigationTitle("LingoLeap Pro")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
            }
            .task {
                await viewModel.storeManager.loadProducts()
            }
        }
    }

    private var headerSection: some View {
        VStack(spacing: 8) {
            Image(systemName: "crown.fill")
                .font(.system(size: 48))
                .foregroundStyle(.yellow)
            Text("Unlock Your Full Potential")
                .font(.title2)
                .bold()
                .multilineTextAlignment(.center)
            Text("Get unlimited access to all features")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private var featureComparison: some View {
        VStack(spacing: 12) {
            FeatureRow(icon: "infinity.circle.fill", title: "Unlimited custom words", free: "50", pro: "Unlimited")
            FeatureRow(icon: "chart.bar.fill", title: "Advanced statistics", free: "Basic", pro: "Full")
            FeatureRow(icon: "sparkles", title: "AI example sentences", free: "—", pro: "30/day")
            FeatureRow(icon: "icloud.fill", title: "iCloud sync", free: "—", pro: "Yes")
            FeatureRow(icon: "paintbrush.fill", title: "Custom themes", free: "—", pro: "Yes")
        }
        .padding(16)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var planSelector: some View {
        VStack(spacing: 12) {
            PlanCard(title: "Monthly", price: viewModel.storeManager.monthlyProduct?.displayPrice ?? "$2.99", period: "/month", planId: "monthly", selectedPlan: $viewModel.selectedPlan)

            PlanCard(title: "Yearly", price: viewModel.storeManager.yearlyProduct?.displayPrice ?? "$19.99", period: "/year", badge: "Best Value", planId: "yearly", selectedPlan: $viewModel.selectedPlan)

            PlanCard(title: "Lifetime", price: viewModel.storeManager.lifetimeProduct?.displayPrice ?? "$39.99", period: "one-time", planId: "lifetime", selectedPlan: $viewModel.selectedPlan)
        }
    }

    private var purchaseButton: some View {
        Button {
            Task {
                if await viewModel.purchase() {
                    dismiss()
                }
            }
        } label: {
            if viewModel.isPurchasing {
                ProgressView()
                    .foregroundStyle(.white)
            } else {
                Text("Subscribe")
                    .font(.headline)
                    .foregroundStyle(.white)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(Color.blue)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var restoreButton: some View {
        Button("Restore Purchases") {
            Task { await viewModel.storeManager.restorePurchases() }
        }
        .font(.subheadline)
        .foregroundStyle(.blue)
    }

    private var disclaimer: some View {
        Text("Payment will be charged to your Apple ID account at confirmation of purchase. Subscriptions automatically renew unless canceled at least 24 hours before the end of the current period.")
            .font(.caption2)
            .foregroundStyle(.tertiary)
            .multilineTextAlignment(.center)
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let free: String
    let pro: String

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(.blue)
                .frame(width: 24)
            Text(title)
                .font(.subheadline)
                .foregroundStyle(.primary)
            Spacer()
            Text(free)
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(width: 60)
            Text(pro)
                .font(.caption)
                .bold()
                .foregroundStyle(.blue)
                .frame(width: 60)
        }
    }
}

struct PlanCard: View {
    let title: String
    let price: String
    let period: String
    var badge: String? = nil
    let planId: String
    @Binding var selectedPlan: String

    var body: some View {
        Button {
            selectedPlan = planId
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Text(title)
                            .font(.body)
                            .bold()
                            .foregroundStyle(.primary)
                        if let badge {
                            Text(badge)
                                .font(.caption2)
                                .bold()
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(Color.blue)
                                .foregroundStyle(.white)
                                .clipShape(Capsule())
                        }
                    }
                    Text("\(price)\(period)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: selectedPlan == planId ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(selectedPlan == planId ? .blue : .secondary)
            }
            .padding(12)
            .background(selectedPlan == planId ? Color.blue.opacity(0.1) : Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(selectedPlan == planId ? Color.blue : Color.clear, lineWidth: 2)
            )
        }
    }
}
