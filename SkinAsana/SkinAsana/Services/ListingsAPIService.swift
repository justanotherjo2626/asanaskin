//
//  ListingsAPIService.swift
//  SkinAsana
//
//

import Foundation

class ListingsAPIService {
    static let shared = ListingsAPIService()
    private let networkClient: NetworkClient
    private var offset: String? =  nil
    let limit = 10
    
    init(networkClient: NetworkClient = NetworkClient()) {
        self.networkClient = networkClient
    }
    
    func fetchListings() async -> [TaskModel] {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "app.asana.com"
        components.path = "/api/1.0/projects/\(self.networkClient.wordsProjectID)/tasks"
        if offset != nil {
            components.queryItems = [
                URLQueryItem(name: "limit", value: "\(limit)"),
                URLQueryItem(name: "offset", value: offset)
                
            ]
        } else {
            components.queryItems = [
                URLQueryItem(name: "limit", value: "\(limit)")
            ]
        }
        guard let url = components.url,
              let apiResponse = await networkClient.fetchListings(url: url) else {
            return []
        }
        self.offset = apiResponse.nextPage?.offset
        return apiResponse.data
    }
}
