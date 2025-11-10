//
//  CarManager.swift
//  car_labtest_168_468
//
//  Created by Thanapong Yamkamol on 10/11/2568 BE.
//


import UIKit
import WebKit

class CarManager {
    static let shared = CarManager()
    private init() {}
    
    var cars: [Car] = []
    
    // 📥 โหลด plist → สร้าง Car objects
    func loadPlist() {
        guard let url = Bundle.main.url(forResource: "car", withExtension: "plist"),
              let data = try? Data(contentsOf: url),
              let array = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil) as? [[String: Any]]
        else {
            print("❌ โหลด car.plist ไม่สำเร็จ")
            return
        }
        
        cars = array.map { Car(from: $0) }
        print("✅ โหลดได้ \(cars.count) ยี่ห้อ")
    }
    
    // 🎞️ Animation method (อยู่ใน Custom Class เดียวกัน)
    func startAnimation(on imageView: UIImageView, with images: [String], duration: TimeInterval = 0.8, completion: @escaping () -> Void) {
        if images.isEmpty {
            completion()
            return
        }
        
        let imageName = images[0]
        imageView.image = UIImage(named: imageName)
        imageView.alpha = 0
        
        UIView.animate(withDuration: duration, animations: {
            imageView.alpha = 1
        }) { _ in
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                let remainingImages = Array(images.dropFirst())
                self.startAnimation(on: imageView, with: remainingImages, duration: duration, completion: completion)
            }
        }
    }
}