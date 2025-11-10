//
//  MapViewModel.swift
//  Runr
//
//  Created by Paul Vilau on 10.11.2025.
//

import Foundation
import MapKit

class MapViewModel: ObservableObject {
    @Published var region: MKCoordinateRegion = MKCoordinateRegion()
    @Published var polyline: MKPolyline?

    init(route: Route?) {
        if let route {
            let coords = route.points.map { $0.clLocationCoordinate }
            if let first = coords.first {
                region = MKCoordinateRegion(
                    center: first,
                    span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
                )
            }
            if !coords.isEmpty {
                polyline = MKPolyline(coordinates: coords, count: coords.count)
            }
        }
    }
}
