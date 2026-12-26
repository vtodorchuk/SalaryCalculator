//
//  AllocationFormView.swift
//  FinancePlanUA
//
//  Created by Vlady Todorchuk on 09.05.2025.
//

import SwiftData
import SwiftUI

struct AllocationFormView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    let salary: Double
    let currency: Currency

    @State private var percentagePoints: Double = 10
    @State private var purpose = ""

    private var fraction: Double {
        max(0, percentagePoints) / 100.0
    }

    private var isValid: Bool {
        percentagePoints > 0 && !purpose.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Category Details") {
                    TextField("Purpose (e.g. Savings, Rent)", text: $purpose)

                    HStack {
                        Text("Share (%)")
                        Spacer()
                        TextField("10", value: $percentagePoints, format: .number)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                    }
                }

                Section("Preview") {
                    HStack {
                        Text("Allocated Amount")
                        Spacer()
                        Text(salary * fraction, format: .currency(code: currency.rawValue))
                            .bold()
                    }
                }
            }
            .fontDesign(.monospaced)
            .navigationTitle("New Allocation")
            .toolbarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveAllocation()
                    }
                    .disabled(!isValid)
                }
            }
        }
        .presentationDetents([.medium])
    }

    private func saveAllocation() {
        let trimmedPurpose = purpose.trimmingCharacters(in: .whitespacesAndNewlines)
        guard isValid else { return }

        let newAllocation = Allocation(percent: fraction, purpose: trimmedPurpose)
        modelContext.insert(newAllocation)
        dismiss()
    }
}
