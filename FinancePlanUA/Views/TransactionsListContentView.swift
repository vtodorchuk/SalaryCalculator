//
//  TransactionsListContentView.swift
//  FinancePlanUA
//
//  Created by Vlady Todorchuk on 09.05.2025.
//

import SwiftData
import SwiftUI

struct TransactionsListContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Transaction.date, order: .reverse) private var transactions: [Transaction]
    @AppStorage("defaultCurrency") private var defaultCurrency: Currency = .usd

    var filterAllocation: Allocation? = nil
    @State private var isShowingAddSheet = false

    private var displayedTransactions: [Transaction] {
        guard let filterAllocation else { return transactions }
        return transactions.filter { $0.allocation == filterAllocation }
    }

    var body: some View {
        Group {
            if displayedTransactions.isEmpty {
                ContentUnavailableView(
                    "No Transactions Yet",
                    systemImage: "tray",
                    description: Text("Log expenses against your budget allocations to track spending.")
                )
            } else {
                List {
                    ForEach(displayedTransactions) { transaction in
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(transaction.title)
                                    .font(.headline)

                                HStack(spacing: 8) {
                                    if let purpose = transaction.allocation?.purpose {
                                        Text(purpose.capitalized)
                                            .font(.caption)
                                            .padding(.horizontal, 6)
                                            .padding(.vertical, 2)
                                            .background(.secondary.opacity(0.15), in: Capsule())
                                    }
                                    Text(transaction.date, format: .dateTime.month(.abbreviated).day())
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }

                            Spacer()

                            Text(transaction.amount, format: .currency(code: transaction.currencyCode))
                                .font(.headline)
                        }
                    }
                    .onDelete(perform: deleteTransactions)
                }
                .listStyle(.plain)
            }
        }
        .fontDesign(.monospaced)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Add Transaction", systemImage: "plus") {
                    isShowingAddSheet = true
                }
            }
        }
        .sheet(isPresented: $isShowingAddSheet) {
            TransactionFormView(
                defaultCurrency: defaultCurrency,
                preselectedAllocation: filterAllocation
            )
        }
    }

    private func deleteTransactions(at offsets: IndexSet) {
        let itemsToDelete = offsets.map { displayedTransactions[$0] }
        withAnimation {
            for item in itemsToDelete {
                modelContext.delete(item)
            }
        }
    }
}
