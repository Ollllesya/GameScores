//
//  BaseNetworkService.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation

class BaseNetworkService<Router: URLRequestConvertible> {
    private let urlSession: URLSession
    
    init(urlSession: URLSession = .shared) {
        self.urlSession = urlSession
    }

    private func handleResponse(_ response: URLResponse) throws {
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.requestFailed(statusCode: httpResponse.statusCode)
        }
    }
    
    func request<T: Decodable>(_ returnType: T.Type, router: Router) async throws -> T {
        let request = try router.makeURLRequest()

        do {
            let (data, response) = try await urlSession.data(for: request)

            try handleResponse(response)

            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601

            do {
                let decoded = try decoder.decode(returnType, from: data)
                return decoded
            } catch let decodingError as DecodingError {
                throw NetworkError.dataConversionFailure(decodingError)
            } catch let urlError as URLError {
                throw NetworkError.transport(urlError)
            } catch {
                throw NetworkError.unknown(error)
            }
        } catch {
            throw error
        }
    }
}
