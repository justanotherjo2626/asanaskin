//
//  NetworkClient.swift
//  SkinAsana
//
//

import Foundation

struct NetworkClient {
    static let workspaceID = "892071173450719"
    let wordsProjectID = "892073084005160"
    private static let token = "Bearer 0/df2870483ef5ffce57418857e8f5f6ea"
    private let decoder: JSONDecoder
    private let session: URLSession
    
    init(decoder: JSONDecoder = JSONDecoder(), session: URLSession = .shared) {
        self.decoder = decoder
        self.session = session
    }
    
    func makeHTTPRequest(url: URL) async throws -> Data {
        var request = URLRequest(url: url)
        request.addValue(NetworkClient.token, forHTTPHeaderField: HeaderField.authorization.rawValue)
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
                throw NetworkError.invalidJSONFormat
            }
            return data
        } catch {
            throw NetworkError.invalidStatusCode
        }
    }
    
    func fetchListings(url: URL) async -> ApiResponseModel? {
        do {
            let data = try await makeHTTPRequest(url: url)
            let response = try self.decoder.decode(ApiResponseModel.self, from: data)
            return response
        } catch {
            print("Could not fetch listings. Invalid json format")
            return nil
        }
    }
    
    private enum HeaderField: String {
        case authorization = "Authorization"
    }
}


enum NetworkError: Error {
    case invalidStatusCode
    case unableToDecodeImage
    case invalidJSONFormat
    case other
}

