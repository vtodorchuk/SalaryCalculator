//
//  AllocationDetailsView.swift
//  FinancePlanUA
//
//  Created by Vlady Todorchuk on 09.05.2025.
//

import SwiftData
import SwiftUI

struct AllocationDetailsView: View {
    let allocation: Allocation
    @Binding var selectedAllocation: Allocation?
    let salary: Double
    let currency: Currency

    @State private var dragOffset: CGSize = .zero
    @State private var isShowingAddTransaction = false

    var body: some View {
        RoundedRectangle(cornerRadius: 12, style: .continuous)
            .fill(.thickMaterial)
            .frame(height: 130)
            .padding()
            .overlay {
                HStack(alignment: .center) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(allocation.purpose.capitalized)
                            .font(.headline)
                        Text(allocation.percent, format: .percent)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text(
                            allocation.allocatedAmount(for: salary),
                            format: .currency(code: currency.rawValue)
                        )
                        if allocation.spentAmount > 0 {
                            Text("Spent: \(allocation.spentAmount.formatted(.currency(code: currency.rawValue)))")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }

                    Spacer()

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Transactions")
                            .font(.subheadline)
                            .bold()

                        Button {
                            isShowingAddTransaction = true
                        } label: {
                            Label("Add", systemImage: "plus.app")
                        }

                        NavigationLink {
                            TransactionsListContentView(filterAllocation: allocation)
                                .navigationTitle(allocation.purpose.capitalized)
                        } label: {
                            Label("View (\(allocation.transactions.count))", systemImage: "chevron.right.square")
                        }
                    }
                }
                .foregroundStyle(.primary)
                .fontDesign(.monospaced)
                .padding()
                .padding(.horizontal, 20)
            }
            .offset(x: dragOffset.width)
            .gesture(
                DragGesture()
                    .onChanged { value in
                        dragOffset = value.translation
                    }
                    .onEnded { value in
                        if abs(value.translation.width) > 100 {
                            withAnimation(.easeOut(duration: 0.25)) {
                                dragOffset.width = value.translation.width > 0 ? 500 : -500
                            } completion: {
                                selectedAllocation = nil
                                dragOffset = .zero
                            }
                        } else {
                            withAnimation {
                                dragOffset = .zero
                            }
                        }
                    }
            )
            .sheet(isPresented: $isShowingAddTransaction) {
                TransactionFormView(defaultCurrency: currency, preselectedAllocation: allocation)
            }
    }
}

#Preview {
    @Previewable @State var selectedAllocation: Allocation? = .init(percent: 0.3, purpose: "Investment")

    NavigationStack {
        if let allocation = selectedAllocation {
            AllocationDetailsView(
                allocation: allocation,
                selectedAllocation: $selectedAllocation,
                salary: 1500,
                currency: .usd
            )
        }
    }
    .modelContainer(for: [Allocation.self, Transaction.self], inMemory: true)
}
