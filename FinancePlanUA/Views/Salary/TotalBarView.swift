//
//  TotalBarView.swift
//  FinancePlanUA
//
//  Created by Vlady Todorchuk on 09.05.2025.
//

import SwiftData
import SwiftUI

struct TotalBarView: View {
    @Query private var allocations: [Allocation]

    let salary: Double
    let currency: Currency
    let onAddTapped: () -> Void

    private var totalAmount: Double {
        allocations.reduce(0) { $0 + $1.allocatedAmount(for: salary) }
    }

    private var totalPercentage: Double {
        allocations.reduce(0) { $0 + $1.percent }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .bottom) {
                Text("Total Allocated:")
                Spacer()
                Text(totalAmount, format: .currency(code: currency.rawValue))
                    .contentTransition(.numericText(value: totalAmount))
            }
            HStack(alignment: .bottom) {
                Text("Total Percentage:")
                Spacer()
                Text(totalPercentage, format: .percent)
                    .foregroundStyle(totalPercentage > 1.0 ? .red : .primary)
                    .contentTransition(.numericText(value: totalPercentage))
            }
        }
        .padding(.vertical, 12)

        HStack(alignment: .bottom) {
            Text("Allocations")
                .font(.headline)

            Spacer()

            Button("Add", systemImage: "plus.circle", action: onAddTapped)
                .foregroundStyle(.primary)
        }
    }
}
