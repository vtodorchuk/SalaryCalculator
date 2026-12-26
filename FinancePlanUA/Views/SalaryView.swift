//
//  SalaryView.swift
//  FinancePlanUA
//
//  Created by Vlady Todorchuk on 09.05.2025.
//

import SwiftData
import SwiftUI

struct SalaryView: View {
    @AppStorage("defaultCurrency") private var currency: Currency = .usd
    @AppStorage("defaultSalary") private var salary: Double = 0
    @State private var isShowingAllocationSheet = false

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Group {
                    SalaryFormView(salary: $salary, currency: currency)
                    separatorHorizontal
                    TotalBarView(
                        salary: salary,
                        currency: currency,
                        onAddTapped: { isShowingAllocationSheet = true }
                    )
                }
                .padding(.horizontal)

                AllocationsListView(currency: currency, salary: salary)
            }
            .fontDesign(.monospaced)
            .navigationTitle("Calculator")
            .toolbarTitleDisplayMode(.inline)
            .sheet(isPresented: $isShowingAllocationSheet) {
                AllocationFormView(salary: salary, currency: currency)
            }
        }
    }

    private var separatorHorizontal: some View {
        RoundedRectangle(cornerRadius: 12, style: .continuous)
            .fill(.gray.opacity(0.4))
            .frame(maxWidth: .infinity)
            .frame(height: 2)
    }
}

#Preview {
    SalaryView()
        .modelContainer(for: [Allocation.self, Transaction.self], inMemory: true)
}
