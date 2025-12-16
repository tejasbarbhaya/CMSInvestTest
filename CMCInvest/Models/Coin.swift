//
//  Coin.swift
//  CMCInvest
//
//  Created by Tejash Barbhaya on 15/12/25.
//

import Foundation

struct Coin: Identifiable, Codable, Equatable {
    let id: String
    let symbol: String
    let name: String
    let image: String
    let current_price: Double
    let price_change_percentage_24h: Double?
}
