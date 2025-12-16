//
//  CoinListViewModelTests.swift
//  CMCInvest
//
//  Created by Tejash Barbhaya on 16/12/25.
//

import XCTest
@testable import CMCInvest

final class CoinListViewModelTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
    
    @MainActor
    func testFetchCoinsSuccess() async {
        let mockCoins: [Coin] = [
            Coin(id: "btc", symbol: "BTC", name: "Bitcoin", image: "", current_price: 50000, price_change_percentage_24h: 1.0),
        ]
        let mockService = MockNetworkService()
        mockService.result = .success(mockCoins)
        
        let viewModel = CoinListViewModel(service: mockService)
        
        
        await viewModel.fetchCoins()
        
        
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertEqual(viewModel.coins.count, mockCoins.count)
    }

    @MainActor
    func testFetchCoinsFailure() async {
        let mockService = MockNetworkService()
        mockService.result = .failure(NetworkError.invalidResponse(statusCode: 500))
        
        let viewModel = CoinListViewModel(service: mockService)
        
        await viewModel.fetchCoins()
        
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNotNil(viewModel.errorMessage)
    }
    
    
}
