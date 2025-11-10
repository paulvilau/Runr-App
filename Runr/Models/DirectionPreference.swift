//
//  DirectionPreference.swift
//  Runr
//
//  Created by Paul Vilau on 10.11.2025.
//

import Foundation

enum DirectionPreference: String, Codable, CaseIterable, Identifiable {
    case north, south, east, west, random

    var id: String { rawValue }

    var label: String {
        switch self {
        case .north:  return "North"
        case .south:  return "South"
        case .east:   return "East"
        case .west:   return "West"
        case .random: return "Random"
        }
    }
}
