//
//  AllocationsListView.swift
//  FinancePlanUA
//
//  Created by Vlady Todorchuk on 09.05.2025.
//

import SwiftData
import SwiftUI

struct AllocationsListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Allocation.percent, order: .reverse) private var allocations: [Allocation]

    let currency: Currency
    let salary: Double

    @State private var selectedAllocation: Allocation?

    var body: some View {
        Group {
            if allocations.isEmpty {
                ContentUnavailableView(
                    "No Allocations Yet",
                    systemImage: "chart.pie",
                    description: Text("Tap Add to split your salary into budget categories.")
                )
            } else {
                List {
                    ForEach(allocations) { allocation in
                        Button {
                            withAnimation {
                                selectedAllocation = allocation
                            }
                        } label: {
                            HStack(alignment: .bottom) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(allocation.percent, format: .percent)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                    Text(
                                        allocation.allocatedAmount(for: salary),
                                        format: .currency(code: currency.rawValue)
                                    )
                                    .font(.headline)
                                }
                                Spacer()
                                Text(allocation.purpose.capitalized)
                                    .font(.body)
                            }
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                    }
                    .onDelete(perform: deleteAllocations)
                }
                .listStyle(.plain)
            }
        }
        .safeAreaInset(edge: .bottom) {
            if let allocation = selectedAllocation {
                AllocationDetailsView(
                    allocation: allocation,
                    selectedAllocation: $selectedAllocation,
                    salary: salary,
                    currency: currency
                )
            }
        }
    }

    private func deleteAllocations(at offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                let item = allocations[index]
                if selectedAllocation == item {
                    selectedAllocation = nil
                }
                modelContext.delete(item)
            }
        }
    }
}
