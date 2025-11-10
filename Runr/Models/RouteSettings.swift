//
//  RouteSettings.swift
//  Runr
//
//  Created by Paul Vilau on 08.11.2025.
//

import Foundation

struct RouteSettings: Codable {
    var distanceMeters: Double
    var radiusMeters: Double
    var direction: DirectionPreference
    var isLoop: Bool
}
