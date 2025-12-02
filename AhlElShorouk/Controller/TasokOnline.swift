//
//  TasokOnline.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 09/07/2021.
//

import UIKit
import GoogleMobileAds

class TasokOnline: UIViewController , GADFullScreenContentDelegate{
 
    
    private var interstitial: GADInterstitialAd?
    
    private let banner :GADBannerView = {
        
    //    "ca-app-pub-3940256099942544/2934735716"
        let banner = GADBannerView()
        banner.adUnitID = "ca-app-pub-1301460283904706/3922675120"

        banner.load(GADRequest())
        banner.backgroundColor = .secondarySystemBackground
        return banner
        
        
    }()

    // google vedio test "ca-app-pub-3940256099942544/5135589807"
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
      //  ca-app-pub-1301460283904706/4138552276
        //  go test ca-app-pub-1301460283904706/4138552276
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
    

    @IBAction func Amazon(_ sender: Any) {
        
      //  UIApplication.shared.open(URL(string: "https://www.amazon.com")!)
        UIApplication.shared.open(URL(string: "https://www.facebook.com/Diva.Designs.eg/")!)

    }
    
    @IBAction func Jumia(_ sender: Any) {
        
        UIApplication.shared.open(URL(string: "https://www.facebook.com/A-for-crochet-104101237660595/")!)

    }
    
    
    @IBAction func Noon(_ sender: Any) {
        
        UIApplication.shared.open(URL(string: "https://www.noon.com/egypt-ar/")!)

    }
    
    @IBAction func Souq(_ sender: Any) {
        
        UIApplication.shared.open(URL(string: "https://egypt.souq.com/eg-ar/")!)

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



//if interstitial != nil {
//    interstitial?.present(fromRootViewController: self)
//  } else {
//    print("Ad wasn't ready")
//  }
