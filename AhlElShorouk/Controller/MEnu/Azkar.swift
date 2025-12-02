//
//  Azkar.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 10/10/2021.
//

import UIKit
import GoogleMobileAds


class Azkar: UIViewController , GADFullScreenContentDelegate {
    
    
    private var interstitial: GADInterstitialAd?
    private let banner :GADBannerView = {
        
        let banner = GADBannerView()
        banner.adUnitID = "ca-app-pub-1301460283904706/3922675120"

        banner.load(GADRequest())
        banner.backgroundColor = .secondarySystemBackground
        return banner
        
        
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        if #available(iOS 13.0, *) {
                    let appearance = UINavigationBarAppearance()
                    appearance.configureWithOpaqueBackground()
                    appearance.backgroundColor = UIColor(red:  0/255.0, green: 128/255.0, blue: 173/255.0, alpha: 100/100.0)
                  //  appearance.shadowColor = .red
                   // appearance.shadowImage = UIImage.color(.white)
                    navigationController?.navigationBar.standardAppearance = appearance;
                    navigationController?.navigationBar.scrollEdgeAppearance = navigationController?.navigationBar.standardAppearance
                }
        
        banner.rootViewController = self
        view.addSubview(banner)
        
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
        
    }
    
    
    
    override func viewDidLayoutSubviews() {
        let height = CGFloat(50)
        //Step 1
       banner.translatesAutoresizingMaskIntoConstraints = false

        //Step 2
        self.view.addSubview(banner)

        //Step 3
        NSLayoutConstraint.activate([

           banner.leadingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.leadingAnchor),
           banner.trailingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.trailingAnchor),
           banner.topAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor,constant: -height),
           banner.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor),
            ])

    }
    
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        if (segue.identifier == "SBAH"){
            if let vc = segue.destination as? AzkarViewData {
                vc.verificationId = "SBAH"
            }
        } else if (segue.identifier == "MSAH"){
            
            if let vc = segue.destination as? AzkarViewData {
                vc.verificationId = "MSAH"
            }
        }
        else if (segue.identifier == "SALAH"){
            
            if let vc = segue.destination as? AzkarViewData {
                vc.verificationId = "SALAH"
            }
        }
        else if (segue.identifier == "AFTERSALAH"){
            
            if let vc = segue.destination as? AzkarViewData {
                vc.verificationId = "AFTERSALAH"
            }
        }
        else if (segue.identifier == "AZKARNOM"){
            
            if let vc = segue.destination as? AzkarViewData {
                vc.verificationId = "AZKARNOM"
            }
        }
        else if (segue.identifier == "AZKARSHYAN"){
            
            if let vc = segue.destination as? AzkarViewData {
                vc.verificationId = "AZKARSHYAN"
            }
        }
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


