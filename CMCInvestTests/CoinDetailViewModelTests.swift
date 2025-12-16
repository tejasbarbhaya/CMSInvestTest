//
//  CoinDetailViewModelTests.swift
//  CMCInvest
//
//  Created by Tejash Barbhaya on 16/12/25.
//

import XCTest
@testable import CMCInvest

final class CoinDetailViewModelTests: XCTestCase {
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
    
    @MainActor
    func testFetchCoinDetailsSuccess() async {
        // Arrange
        let mockService = MockNetworkService()
        let testDetail = CoinDetail(
            id: "bitcoin",
            symbol: "BTC",
            name: "Bitcoin",
            image: "",
            current_price: 50000,
            market_cap: 900_000,
            market_cap_rank: 1,
            total_volume: 100_000,
            high_24h: 51000,
            low_24h: 49000,
            price_change_percentage_24h: 2.5,
            ath: 69000,
            ath_date: "2021-11-10",
            atl: 67,
            atl_change_percentage: 100_000
        )

        mockService.coinsToReturn = [testDetail]
        let viewModel = CoinDetailViewModel(service: mockService)

        // Act
        await viewModel.fetchCoinDetails(id: "bitcoin")

        // Assert
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertEqual(viewModel.detail?.id, "bitcoin")
        XCTAssertEqual(viewModel.detail?.name, "Bitcoin")
        XCTAssertEqual(viewModel.detail?.current_price, 50000)
    }

    @MainActor
    func testFetchCoinDetailsFailure() async {
        let mockService = MockNetworkService()
        mockService.errorToThrow = NetworkError.invalidResponse(statusCode: 404)
        let viewModel = CoinDetailViewModel(service: mockService)

        await viewModel.fetchCoinDetails(id: "invalid")

        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNotNil(viewModel.errorMessage)
        XCTAssertNil(viewModel.detail)
    }
}

