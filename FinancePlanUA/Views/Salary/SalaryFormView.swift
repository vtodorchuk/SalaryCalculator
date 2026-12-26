//
//  SalaryFormView.swift
//  FinancePlanUA
//
//  Created by Vlady Todorchuk on 09.05.2025.
//

import SwiftUI

struct SalaryFormView: View {
    @Binding var salary: Double
    let currency: Currency
    @FocusState private var isFocused: Bool

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text("Salary:")
            TextField("Your salary", value: $salary, format: .number)
                .keyboardType(.decimalPad)
                .focused($isFocused)
            Text(currency.rawValue)
                .foregroundStyle(.secondary)
        }
        .font(.title2)
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                if isFocused {
                    Button("Done") {
                        isFocused = false
                    }
                }
            }
        }
    }
}
