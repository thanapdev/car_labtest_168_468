//
//  MapViewController.swift
//  car_labtest_168_468
//
//  Created by Thanapong Yamkamol on 10/11/2568 BE.
//


import UIKit
import MapKit

class MapViewController: UIViewController {
    @IBOutlet weak var mapView: MKMapView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupMap()
    }
    
    private func setupMap() {
        // ปักหมุด 2 จุด
        let locations: [(name: String, lat: CLLocationDegrees, lng: CLLocationDegrees)] = [
            ("BITEC บางนา", 13.6703, 100.5762),
            ("เมืองทองธานี", 13.9135, 100.5032)
        ]
        
        for loc in locations {
            let annotation = MKPointAnnotation()
            annotation.title = loc.name
            annotation.coordinate = CLLocationCoordinate2D(latitude: loc.lat, longitude: loc.lng)
            mapView.addAnnotation(annotation)
        }
        
        // ซูมให้เห็นทั้งสองจุด
        let coordinateRegion = MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 13.8, longitude: 100.5),
            span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
        )
        mapView.setRegion(coordinateRegion, animated: true)
    }
}