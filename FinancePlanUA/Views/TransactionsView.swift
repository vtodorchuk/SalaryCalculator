//
//  TransactionsView.swift
//  FinancePlanUA
//
//  Created by Vlady Todorchuk on 09.05.2025.
//

import SwiftData
import SwiftUI

struct TransactionsView: View {
    var body: some View {
        NavigationStack {
            TransactionsListContentView()
                .navigationTitle("Transactions")
        }
    }
}

#Preview {
    TransactionsView()
        .modelContainer(for: [Allocation.self, Transaction.self], inMemory: true)
}
