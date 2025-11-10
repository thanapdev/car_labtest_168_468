//
//  CarListViewController.swift
//  car_labtest_168_468
//
//  Created by Thanapong Yamkamol on 10/11/2568 BE.
//


import UIKit
import WebKit

class CarListViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        
        if let path = Bundle.main.path(forResource: "car", ofType: "plist") {
            print("✅ พบไฟล์ที่: \(path)")
            
            do {
                let data = try Data(contentsOf: URL(fileURLWithPath: path))
                let plist = try PropertyListSerialization.propertyList(from: data, format: nil)
                print("✅ โครงสร้าง plist: \(plist)")
            } catch {
                print("❌ อ่านไฟล์ไม่ได้: \(error)")
            }
        } else {
            print("❌ ไม่พบ car.plist ใน bundle!")
        }
        
        // ✅ ตรวจสอบว่า cars ว่างไหม
        if CarManager.shared.cars.isEmpty {
            print("⚠️ cars ยังว่าง — กำลังโหลด...")
            CarManager.shared.loadPlist()
            
            // ✅ หลังโหลดเสร็จ → Reload Table View
            DispatchQueue.main.async {
                self.tableView.reloadData()
            }
        }
    }
}

extension CarListViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return CarManager.shared.cars.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CarCell", for: indexPath) as! CarTableViewCell
        let car = CarManager.shared.cars[indexPath.row]
        cell.brandLabel.text = car.brandName
        cell.codeLabel.text = car.code
        cell.logoImageView.image = UIImage(named: car.logoImageName)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let car = CarManager.shared.cars[indexPath.row]
        
        // เปิดเว็บ
        if let url = URL(string: car.websiteURL) {
            let webView = WKWebView(frame: view.bounds)
            webView.load(URLRequest(url: url))
            
            let webVC = UIViewController()
            webVC.view.addSubview(webView)
            webVC.title = car.brandName
            navigationController?.pushViewController(webVC, animated: true)
        }
    }
}
