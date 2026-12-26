//
//  Allocation.swift
//  FinancePlanUA
//
//  Created by Vlady Todorchuk on 09.05.2025.
//

import Foundation
import SwiftData

@Model
final class Allocation {
    var percent: Double
    var purpose: String

    @Relationship(deleteRule: .cascade, inverse: \Transaction.allocation)
    var transactions: [Transaction] = []

    init(percent: Double, purpose: String) {
        self.percent = percent
        self.purpose = purpose
    }

    func allocatedAmount(for salary: Double) -> Double {
        salary * percent
    }

    var spentAmount: Double {
        transactions.reduce(0) { $0 + $1.amount }
    }
}
