//
//  TransactionFormView.swift
//  FinancePlanUA
//
//  Created by Vlady Todorchuk on 09.05.2025.
//

import SwiftData
import SwiftUI

struct TransactionFormView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Query(sort: \Allocation.purpose) private var allocations: [Allocation]

    let defaultCurrency: Currency
    var preselectedAllocation: Allocation? = nil

    @State private var title = ""
    @State private var amount: Double = 0
    @State private var currency: Currency = .usd
    @State private var date: Date = .now
    @State private var selectedAllocation: Allocation?

    private var isValid: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && amount > 0
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Details") {
                    TextField("Title (e.g. Groceries)", text: $title)

                    HStack {
                        Text("Amount")
                        Spacer()
                        TextField("0", value: $amount, format: .number)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                    }

                    Picker("Currency", selection: $currency) {
                        ForEach(Currency.allCases) { item in
                            Text(item.rawValue).tag(item)
                        }
                    }

                    DatePicker("Date", selection: $date, displayedComponents: .date)
                }

                if !allocations.isEmpty {
                    Section("Category") {
                        Picker("Allocation", selection: $selectedAllocation) {
                            Text("None").tag(Optional<Allocation>.none)
                            ForEach(allocations) { allocation in
                                Text(allocation.purpose.capitalized)
                                    .tag(Optional(allocation))
                            }
                        }
                    }
                }
            }
            .fontDesign(.monospaced)
            .navigationTitle("New Transaction")
            .toolbarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveTransaction()
                    }
                    .disabled(!isValid)
                }
            }
            .onAppear {
                currency = defaultCurrency
                selectedAllocation = preselectedAllocation
            }
        }
        .presentationDetents([.medium, .large])
    }

    private func saveTransaction() {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard isValid else { return }

        let transaction = Transaction(
            title: trimmedTitle,
            amount: amount,
            currency: currency,
            date: date,
            allocation: selectedAllocation
        )
        modelContext.insert(transaction)
        dismiss()
    }
}
