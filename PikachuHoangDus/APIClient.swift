//
//  APIClient.swift
//  PikachuHoangDus
//
//  Created by Nguyễn Đức Hùng - Amobear on 29/4/26.
//

import Foundation

enum APIError: Error{
    case invalidURL
    case invalidResponse
    case invalidData
    case noInput
    case noResponse
}


final class APIClient{
	static let shared = APIClient()
	
	private let baseAPI = "https://pokeapi.co/api/v2"
	
	//pokémon lookup using name or id number
	func getPokemon(input: String) async throws -> Pokemon? {
		
		if input.isEmpty {
			throw APIError.noInput
		}
		
		print("searching for: \(input)")
		
		let endpoint: String = "\(baseAPI)/pokemon/\(input)"

		guard let url = URL(string: endpoint) else {
			throw APIError.invalidURL
            
		}
        
		let (data, response) = try await URLSession.shared.data(from: url)
		
		guard let response = response as? HTTPURLResponse else {
			throw APIError.noResponse
		}
		
		if response.statusCode == 200{
			print("ok")
		} else {
			throw APIError.invalidResponse
		}
		
		do {
			let decoder = JSONDecoder()
			return try decoder.decode(Pokemon.self, from: data)
		} catch {
			throw APIError.invalidData
		}
	}
}
