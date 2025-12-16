//
//  MockNetworkService.swift
//  CMCInvest
//
//  Created by Tejash Barbhaya on 16/12/25.
//

import XCTest
@testable import CMCInvest

class MockNetworkService: NetworkServiceProtocol {
    var coinsToReturn: [CoinDetail]?
    var errorToThrow: Error?
    
    func fetchCoinDetail(id: String) async throws -> CoinDetail? {
        if let error = errorToThrow {
            throw error
        }
        return coinsToReturn?.first
    }
    
    var result: Result<[Coin], Error>!

    func fetchCoins() async throws -> [Coin] {
        switch result {
        case .success(let coins):
            return coins
        case .failure(let error):
            throw error
        case .none:
            return []
        }
    }
}
