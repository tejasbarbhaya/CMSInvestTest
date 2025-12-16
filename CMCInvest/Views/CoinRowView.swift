//
//  CoinRowView.swift
//  CMCInvest
//
//  Created by Tejash Barbhaya on 15/12/25.
//

import SwiftUI

struct CoinRowView: View {
    let coin: Coin
    
    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: coin.image)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                case .success(let image):
                    image.resizable().scaledToFit()
                case .failure:
                    Image(systemName: "photo")
                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 40, height: 40)
            
            VStack(alignment: .leading) {
                Text(coin.symbol.uppercased()).foregroundColor(Color("theamColor")).font(.headline)
                    .accessibilityLabel("Accessibility Label by CMSInvest for coin symbol \(coin.symbol.uppercased())")
                    .accessibilityHint("Please click to push into coin detail screen")
                
                Text(coin.name).foregroundColor(Color("theamColor")).font(.subheadline)
            }
            
            Spacer()
            
            VStack(alignment: .trailing) {
                Text(coin.current_price, format: .currency(code: "USD")).foregroundColor(Color("theamColor"))
                    .font(.subheadline)
                
                HStack(spacing: 4) {
                    let change = coin.price_change_percentage_24h ?? 0
                    Text(String(format: "%.2f%%", change))
                        .foregroundColor(change >= 0 ? .green : .red)
                    Image(systemName: change >= 0 ? "arrow.up" : "arrow.down")
                        .foregroundColor(change >= 0 ? .green : .red)
                }
                .font(.caption)
            }
        }
        .padding(.vertical, 8)
    }
}

