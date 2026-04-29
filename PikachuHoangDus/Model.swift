//
//  PokemonItem.swift
//  PikachuHoangDus
//
//  Created by Nguyễn Đức Hùng - Amobear on 29/4/26.
//

import Foundation
 
// MARK: - UI Contract
// Những field View cần:
//   id, name → header card
//   height, weight → info row
//   types[].type.name → type badge
//   stats[].base_stat + stats[].stat.name → stat bar
//   sprites: front_default, back_default?, front_shiny, back_shiny?
//            + animated GIF (versions→generation-v→black-white→animated→front_default)
//            + showdown sprite (other→showdown→front_default)
 
// MARK: - Root Model
 
struct Pokemon: Codable, Equatable {
 
    let id: Int
    let name: String
    let height: Int
    let weight: Int
    let types: [TypeEntry]
    let stats: [StatEntry]
    let sprites: Sprites
 
    // MARK: Computed — UI ready, không xử lý trong View
 
    var capitalizedName: String {
        name.prefix(1).uppercased() + name.dropFirst()
    }
 
    /// "fire" → "Fire", "fire, flying" → "Fire, Flying"
    var typeLabel: String {
        types
            .map { $0.typeName.capitalized }
            .joined(separator: ", ")
    }
 
    /// Danh sách URL sprite theo thứ tự ưu tiên hiển thị
    var spriteURLs: [String] {
        var urls: [String] = []
        urls.append(sprites.frontDefault)
        if let back = sprites.backDefault { urls.append(back) }
        urls.append(sprites.frontShiny)
        if let backShiny = sprites.backShiny { urls.append(backShiny) }
        return urls
    }
 
    // MARK: CodingKeys — chỉ map field cần, bỏ qua mọi thứ khác
 
    enum CodingKeys: String, CodingKey {
        case id, name, height, weight, types, stats, sprites
        // abilities, moves, game_indices, held_items, forms, cries … bị bỏ qua hoàn toàn
    }
}
 
// MARK: - Sprites
// Dùng custom init(from:) để drill thẳng vào nested sâu
// Không tạo struct trung gian cho versions / other / genv / blackwhite / animatedGIF
 
struct Sprites: Codable, Equatable {
    // Flat PNG — fallback
    let frontDefault: String
    let frontShiny: String
    let backDefault: String?
    let backShiny: String?

    // Animated GIF — ưu tiên hiển thị
    let animatedFront: String?
    let animatedFrontShiny: String?
    let animatedBack: String?
    let animatedBackShiny: String?

    private enum RootKeys: String, CodingKey {
        case frontDefault = "front_default"
        case frontShiny   = "front_shiny"
        case backDefault  = "back_default"
        case backShiny    = "back_shiny"
        case versions
    }
    private enum VersionsKeys: String, CodingKey { case generationV = "generation-v" }
    private enum GenVKeys: String, CodingKey { case blackWhite = "black-white" }
    private enum BlackWhiteKeys: String, CodingKey { case animated }
    private enum AnimatedKeys: String, CodingKey {
        case frontDefault = "front_default"
        case frontShiny   = "front_shiny"
        case backDefault  = "back_default"
        case backShiny    = "back_shiny"
    }

    init(from decoder: Decoder) throws {
        let root = try decoder.container(keyedBy: RootKeys.self)

        frontDefault = try root.decode(String.self,          forKey: .frontDefault)
        frontShiny   = try root.decode(String.self,          forKey: .frontShiny)
        backDefault  = try root.decodeIfPresent(String.self, forKey: .backDefault)
        backShiny    = try root.decodeIfPresent(String.self, forKey: .backShiny)

        // Drill vào animated
        let versions = try? root.nestedContainer(keyedBy: VersionsKeys.self,  forKey: .versions)
        let genV     = try? versions?.nestedContainer(keyedBy: GenVKeys.self,  forKey: .generationV)
        let bw       = try? genV?.nestedContainer(keyedBy: BlackWhiteKeys.self, forKey: .blackWhite)
        let animated = try? bw?.nestedContainer(keyedBy: AnimatedKeys.self,   forKey: .animated)

        animatedFront      = try? animated?.decodeIfPresent(String.self, forKey: .frontDefault) ?? nil
        animatedFrontShiny = try? animated?.decodeIfPresent(String.self, forKey: .frontShiny)   ?? nil
        animatedBack       = try? animated?.decodeIfPresent(String.self, forKey: .backDefault)  ?? nil
        animatedBackShiny  = try? animated?.decodeIfPresent(String.self, forKey: .backShiny)    ?? nil
    }

    func encode(to encoder: Encoder) throws {}

    /// 4 ảnh theo thứ tự: ưu tiên GIF, fallback PNG
    var allURLs: [String] {
        [
            animatedFront      ?? frontDefault,
            animatedFrontShiny ?? frontShiny,
            animatedBack       ?? backDefault,
            animatedBackShiny  ?? backShiny
        ].compactMap { $0 }
    }
}
// MARK: - StatEntry
// Chỉ lấy base_stat và stat.name — bỏ stat.url
 
struct StatEntry: Codable, Equatable {
 
    let baseStat: Int
    let statName: String
 
    private enum CodingKeys: String, CodingKey {
        case baseStat = "base_stat"
        case stat
    }
 
    private enum StatInfoKeys: String, CodingKey {
        case name
    }
 
    init(from decoder: Decoder) throws {
        let root     = try decoder.container(keyedBy: CodingKeys.self)
        baseStat     = try root.decode(Int.self, forKey: .baseStat)
        let statInfo = try root.nestedContainer(keyedBy: StatInfoKeys.self, forKey: .stat)
        statName     = try statInfo.decode(String.self, forKey: .name)
    }
 
    func encode(to encoder: Encoder) throws {
        var root = encoder.container(keyedBy: CodingKeys.self)
        try root.encode(baseStat, forKey: .baseStat)
    }
 
    /// Normalize về 0.0–1.0 dùng trực tiếp cho SwiftUI ProgressView
    /// Max stat trong game là 255 (base stat cap)
    var normalizedValue: Double {
        min(Double(baseStat) / 255.0, 1.0)
    }
 
    /// Tên hiển thị đẹp hơn: "special-attack" → "Sp. Atk"
    var displayName: String {
        switch statName {
        case "hp":              return "HP"
        case "attack":          return "Attack"
        case "defense":         return "Defense"
        case "special-attack":  return "Sp. Atk"
        case "special-defense": return "Sp. Def"
        case "speed":           return "Speed"
        default:                return statName.capitalized
        }
    }
}
 
// MARK: - TypeEntry
// Chỉ lấy type.name — bỏ slot và type.url
 
struct TypeEntry: Codable, Equatable {
 
    let typeName: String   // flatten trực tiếp
 
    private enum CodingKeys: String, CodingKey {
        case type
        // slot bị bỏ qua
    }
 
    private enum TypeInfoKeys: String, CodingKey {
        case name
        // url bị bỏ qua
    }
 
    init(from decoder: Decoder) throws {
        let root     = try decoder.container(keyedBy: CodingKeys.self)
        let typeInfo = try root.nestedContainer(keyedBy: TypeInfoKeys.self, forKey: .type)
        typeName     = try typeInfo.decode(String.self, forKey: .name)
    }
 
    func encode(to encoder: Encoder) throws {
        var root = encoder.container(keyedBy: CodingKeys.self)
        var typeContainer = root.nestedContainer(keyedBy: TypeInfoKeys.self, forKey: .type)
        try typeContainer.encode(typeName, forKey: .name)
    }
}
