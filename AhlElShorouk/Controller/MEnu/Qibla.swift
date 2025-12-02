//
//  Qibla.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 09/09/2021.
//

import UIKit
import CoreLocation
import GoogleMobileAds


class Qibla: UIViewController , CLLocationManagerDelegate , GADFullScreenContentDelegate {
    
    @IBOutlet weak var ImageQibla: UIImageView!
    
    
    private var interstitial: GADInterstitialAd?
    private let banner :GADBannerView = {
        
        let banner = GADBannerView()
        banner.adUnitID = "ca-app-pub-1301460283904706/3922675120"
        
        //  ca-app-pub-1301460283904706/3922675120
        // google ttst = ca-app-pub-3940256099942544/6300978111
        
        banner.load(GADRequest())
        banner.backgroundColor = .secondarySystemBackground
        return banner
        
        
    }()
    
    let locationDelegate = LocationDelegate()
    var latestLocation: CLLocation? = nil
    var yourLocationBearing: CGFloat { return latestLocation?.bearingToLocationRadian(self.yourLocation) ?? 0 }
    var yourLocation: CLLocation {
        get { return UserDefaults.standard.currentLocation }
    
      set { UserDefaults.standard.currentLocation = newValue }
    }
    
    let locationManager: CLLocationManager = {
      $0.requestWhenInUseAuthorization()
      $0.desiredAccuracy = kCLLocationAccuracyBest
      $0.startUpdatingLocation()
      $0.startUpdatingHeading()
      return $0
    }(CLLocationManager())

    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        
        let request = GADRequest()
        GADInterstitialAd.load(withAdUnitID:"ca-app-pub-1301460283904706/4138552276",
                               request: request,
                               completionHandler: { [self] ad, error in
            if let error = error {
                print("Failed to load interstitial ad with error: \(error.localizedDescription)")
                return
            }
            interstitial = ad
            interstitial?.present(fromRootViewController: self)
            interstitial?.fullScreenContentDelegate = self
            
        })
        
        banner.rootViewController = self
        view.addSubview(banner)
        
        
        if #available(iOS 13.0, *) {
                    let appearance = UINavigationBarAppearance()
                    appearance.configureWithOpaqueBackground()
                    appearance.backgroundColor = UIColor(red:  0/255.0, green: 128/255.0, blue: 173/255.0, alpha: 100/100.0)
                  //  appearance.shadowColor = .red
                   // appearance.shadowImage = UIImage.color(.white)
                    navigationController?.navigationBar.standardAppearance = appearance;
                    navigationController?.navigationBar.scrollEdgeAppearance = navigationController?.navigationBar.standardAppearance
                }
        
        //   print("EshtaYaBasha\(UserDefaults.standard.currentLocation)")
        
        locationManager.delegate = locationDelegate
        var qiblaAngle : CGFloat = 0.0
        
        locationDelegate.errorCallback = { error in
            //self.angleLabel.text = error
            self.ImageQibla.isHidden = true
            print(error)
        }
        
        locationDelegate.locationCallback = { location in
            self.latestLocation = location
            
            let phiK = 21.4*CGFloat.pi/180.0
            let lambdaK = 39.8*CGFloat.pi/180.0
            let phi = CGFloat(location.coordinate.latitude) * CGFloat.pi/180.0
            let lambda =  CGFloat(location.coordinate.longitude) * CGFloat.pi/180.0
            qiblaAngle = 180.0/CGFloat.pi * atan2(sin(lambdaK-lambda),cos(phi)*tan(phiK)-sin(phi)*cos(lambdaK-lambda))
            //  self.angleLabel.text = "\(Int(qiblaAngle.rounded()))°"
            
            self.ImageQibla.isHidden = false
        }
        
        locationDelegate.headingCallback = { newHeading in
            
            func computeNewAngle(with newAngle: CGFloat) -> CGFloat {
                let heading = self.yourLocationBearing - newAngle.degreesToRadians
                return CGFloat(heading)
            }
            
            UIView.animate(withDuration: 0.5) {
                let angle = (CGFloat.pi/180 * -(CGFloat(newHeading) - qiblaAngle))
                self.ImageQibla.transform = CGAffineTransform(rotationAngle: angle)
                
            }
        }
        
    }
    
    
    override func viewDidLayoutSubviews() {
        banner.frame = CGRect(x: 0, y: view.frame.height-100, width: view.frame.size.width, height: 50)
    }
    
    /// Tells the delegate that the ad failed to present full screen content.
    func ad(_ ad: GADFullScreenPresentingAd, didFailToPresentFullScreenContentWithError error: Error) {
        print("Ad did fail to present full screen content.")
        
        
    }
    
    /// Tells the delegate that the ad presented full screen content.
    func adDidPresentFullScreenContent(_ ad: GADFullScreenPresentingAd) {
        print("Ad did present full screen content.")
    }
    
    /// Tells the delegate that the ad dismissed full screen content.
    func adDidDismissFullScreenContent(_ ad: GADFullScreenPresentingAd) {
        print("Ad did dismiss full screen content.")
    }
    
    
    
    
}
