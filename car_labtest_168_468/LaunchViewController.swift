//
//  LaunchViewController.swift
//  car_labtest_168_468
//
//  Created by Thanapong Yamkamol on 10/11/2568 BE.
//

import UIKit

class LaunchViewController: UIViewController {
    
    @IBOutlet weak var logoImageView: UIImageView!
    @IBOutlet weak var welcomeButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        startLogoAnimation()
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor(red: 1.0, green: 0.5, blue: 0.7, alpha: 1.0) // สีชมพู
        welcomeButton.layer.cornerRadius = 15
        // ✅ แสดงปุ่มทันที ไม่ซ่อน
        welcomeButton.isHidden = false
    }
    
    private func startLogoAnimation() {
        let logos = [
            "astonmartin-logo",
            "audi-logo",
            "benz-logo",
            "bmw-logo",
            "byd-logo",
            "changan-logo",
            "deepal-logo",
            "ferrari-logo",
            "ford-logo",
            "gac-logo",
            "geely-logo",
            "gwm-logo",
            "honda-logo",
            "hyundai-logo",
            "isuzu-logo",
            "jeep-logo",
            "kia-logo",
            "lamborghini-logo",
            "land-rover-logo",
            "lexus-logo",
            "lotus-logo",
            "maserati-logo",
            "mazda-logo",
            "mg-logo",
            "mini-logo",
            "mitsubishi-logo",
            "neta-logo",
            "nissan-logo",
            "omoda-logo",
            "peugeot-logo",
            "porsche-logo",
            "subaru-logo",
            "suzuki-logo",
            "tesla-logo",
            "toyota-logo",
            "volvo-logo",
            "vw-logo",
            "wuling-logo",
            "xpeng-logo"
        ]
        
        // ✅ เริ่ม animation แบบ loop ไม่หยุด → เร็วขึ้น
        animateLogos(logos: logos, index: 0)
    }
    
    private func animateLogos(logos: [String], index: Int) {
        guard !logos.isEmpty else { return }
        
        let currentLogo = logos[index % logos.count]
        logoImageView.image = UIImage(named: currentLogo)
        logoImageView.alpha = 0
        
        // ✅ ลด duration → 0.5 วินาที (เร็วขึ้น)
        UIView.animate(withDuration: 0.2, animations: {
            self.logoImageView.alpha = 1
        }) { _ in
            // ✅ ไม่รอ 1 วินาที → เริ่มภาพถัดไปทันที
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                self.animateLogos(logos: logos, index: index + 1)
            }
        }
    }
    
    @IBAction func welcomeButtonTapped(_ sender: UIButton) {
        performSegue(withIdentifier: "showTabBar", sender: nil)
    }
}
