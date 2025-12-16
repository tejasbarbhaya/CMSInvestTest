//
//  Constants.swift
//  CMCInvest
//
//  Created by Tejash Barbhaya on 16/12/25.
//

enum API {
    static let baseURL = "https://api.coingecko.com/api/v3/coins/markets"
    
    static let coinListURL = """
    \(baseURL)?x-cg-demo-api-key=CG-xxcGCMWaV68vFQxAeLALTMQN\
    &vs_currency=usd&category=layer-1&price_change_percentage=1h
    """
    
    static func coinDetailURL(for id: String) -> String {
        return """
        \(baseURL)?vs_currency=usd&ids=\(id)\
        &include_platform=false&x-cg-demo-api-key=CG-xxcGCMWaV68vFQxAeLALTMQN
        """
    }
}
