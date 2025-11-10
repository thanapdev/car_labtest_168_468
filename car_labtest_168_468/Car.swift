//
//  Car.swift
//  car_labtest_168_468
//
//  Created by Thanapong Yamkamol on 10/11/2568 BE.
//


import Foundation

class Car {
    var brandName: String = ""
    var code: String = ""
    var logoImageName: String = ""
    var websiteURL: String = ""
    
    init(from dict: [String: Any]) {
        self.brandName = dict["brandName"] as? String ?? ""
        self.code = dict["code"] as? String ?? ""
        self.logoImageName = dict["logoImageName"] as? String ?? ""
        self.websiteURL = dict["websiteURL"] as? String ?? ""
    }
}