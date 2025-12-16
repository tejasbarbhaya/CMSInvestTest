//
//  CoinDetail.swift
//  CMCInvest
//
//  Created by Tejash Barbhaya on 16/12/25.
//

struct CoinDetail: Identifiable, Codable {
    let id: String
    let symbol: String
    let name: String
    let image: String
    let current_price: Double?
    let market_cap: Double?
    let market_cap_rank: Int?
    let total_volume: Double?
    let high_24h: Double?
    let low_24h: Double?
    let price_change_percentage_24h: Double?
    let ath: Double?
    let ath_date: String?
    let atl: Double?
    let atl_change_percentage: Double?
}
