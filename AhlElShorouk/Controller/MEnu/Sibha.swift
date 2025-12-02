//
//  Sibha.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 10/10/2021.
//

import UIKit
import AudioToolbox
import GoogleMobileAds



class Sibha: UIViewController , GADFullScreenContentDelegate {

    @IBOutlet  weak var sobhanallah: UIButton!
    @IBOutlet  weak var elhumdllaH: UIButton!
    @IBOutlet  weak var savv3ddtasbih: UILabel!
    @IBOutlet  weak var changename: UIButton!
    @IBOutlet  weak var ViewCount: UILabel!
    
    @IBOutlet weak var Count: UILabel!
    
    private var interstitial: GADInterstitialAd?
    private let banner :GADBannerView = {
        
        let banner = GADBannerView()
        banner.adUnitID = "ca-app-pub-1301460283904706/3922675120"

        banner.load(GADRequest())
        banner.backgroundColor = .secondarySystemBackground
        return banner
        
        
    }()
    
    var someValue: Int = 0 {
          didSet {
            ViewCount.text = "\(someValue)"
             
              Count.text = "\(someValue)"
          }
    }
    
    var AllValue: Int = 0 {
          didSet {
            savv3ddtasbih.text = "\(AllValue)"
          }
    }
    
    
    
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
        
  
        
        someValue = 0
        AllValue = 0
        savv3ddtasbih.text = "عدد تسبيحات اليوم  "+"\( UserDefaults.standard.integer(forKey: "AllGet"))"
        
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
    
    @IBAction  func fullscrencounteer(_ sender: Any) {
        
        someValue += 1
        
   //    AudioServicesPlayAlertSoundWithCompletion(SystemSoundID(kSystemSoundID_Vibrate)) { } << -  This defult 30 Sec Vibrate
       // AudioServicesPlaySystemSound(1519)
        
        
        AudioServicesPlaySystemSound(1520) // Actuate "Pop" feedback (strong boom)
        AllValue += 1
        savv3ddtasbih.text = "عدد تسبيحات اليوم  "+"\(AllValue)"
        UserDefaults.standard.set(AllValue, forKey: "AllGet")

        
    }
    
    @IBAction   func Rset(_ sender: Any) {
        
        
        someValue = 0
       
    }
    
    

    
    
    @IBAction   func ResetTasbi7atElYoom(_ sender: Any) {
        
        AllValue = 0
    }
    
    
    
    
    @IBAction   func allahAkbar(_ sender: Any) {
        
        
        elhumdllaH.setBackgroundImage(UIImage(named: "sebha1"), for: .normal)
        changename.setBackgroundImage(UIImage(named: "quransurabtn"), for: .normal)
        sobhanallah.setBackgroundImage(UIImage(named: "sebha1"), for: .normal)
        someValue = 0
        someValue += 1
        
    }
    
    
    @IBAction func sob7anallah(_ sender: Any) {
        

        elhumdllaH.setBackgroundImage(UIImage(named: "sebha1"), for: .normal)
        changename.setBackgroundImage(UIImage(named: "sebha1"), for: .normal)
        sobhanallah.setBackgroundImage(UIImage(named: "quransurabtn"), for: .normal)
        someValue = 0
        someValue += 1
        
        
        
    }
    
    
    @IBAction  func elhumdllah(_ sender: Any) {
        

      
        
        elhumdllaH.setBackgroundImage(UIImage(named: "quransurabtn"), for: .normal)
        changename.setBackgroundImage(UIImage(named: "sebha1"), for: .normal)
        sobhanallah.setBackgroundImage(UIImage(named: "sebha1"), for: .normal)
        someValue = 0
        someValue += 1
        
        
        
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
