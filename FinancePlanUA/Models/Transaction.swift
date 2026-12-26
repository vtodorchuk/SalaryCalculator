//
//  Transaction.swift
//  FinancePlanUA
//
//  Created by Vlady Todorchuk on 09.05.2025.
//

import Foundation
import SwiftData

@Model
final class Transaction {
    var title: String
    var amount: Double
    var currencyCode: String
    var date: Date
    var allocation: Allocation?

    init(
        title: String,
        amount: Double,
        currency: Currency,
        date: Date = .now,
        allocation: Allocation? = nil
    ) {
        self.title = title
        self.amount = amount
        self.currencyCode = currency.rawValue
        self.date = date
        self.allocation = allocation
    }
}
