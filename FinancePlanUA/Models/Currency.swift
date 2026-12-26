//
//  Currency.swift
//  FinancePlanUA
//
//  Created by Vlady Todorchuk on 09.05.2025.
//

import Foundation

enum Currency: String, CaseIterable, Codable, Identifiable {
    case usd = "USD"
    case euro = "EUR"
    case uah = "UAH"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .usd: "$"
        case .euro: "€"
        case .uah: "₴"
        }
    }
}
