//
//  Route.swift
//  Runr
//
//  Created by Paul Vilau on 08.11.2025.
//

import Foundation

struct Route: Identifiable, Codable {
    let id: String
    let createdAt: Date
    let distanceMeters: Double
    let isLoop: Bool
    let points: [Coordinate]
}
