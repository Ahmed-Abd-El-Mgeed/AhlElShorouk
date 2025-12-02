//
//  ContactUs.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 05/10/2021.
//

import UIKit
import MessageUI
import GoogleMobileAds


class ContactUs: BaseViewController , MFMailComposeViewControllerDelegate , GADFullScreenContentDelegate {
    
    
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
        
      //  addSlideMenuButton()
        
        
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
        
        if #available(iOS 13.0, *) {
                    let appearance = UINavigationBarAppearance()
                    appearance.configureWithOpaqueBackground()
                    appearance.backgroundColor = UIColor(red:  0/255.0, green: 128/255.0, blue: 173/255.0, alpha: 100/100.0)
                  //  appearance.shadowColor = .red
                   // appearance.shadowImage = UIImage.color(.white)
             navigationController?.navigationBar.tintColor = .white
                    navigationController?.navigationBar.standardAppearance = appearance;
                    navigationController?.navigationBar.scrollEdgeAppearance = navigationController?.navigationBar.standardAppearance
                }

        let navBarColor = navigationController!.navigationBar
        navBarColor.barTintColor =
            UIColor(red:  0/255.0, green: 128/255.0, blue: 173/255.0, alpha: 100/100.0)
        self.navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white]

        let imageView = UIImageView(frame: CGRect(x: 0, y: 0, width: 38, height: 38))

        imageView.contentMode = .scaleAspectFit
          let image = UIImage(named: "SplashImg")
          imageView.image = image
          navigationItem.titleView = imageView
        
//        let backbutton = UIButton(type: .custom)
//        backbutton.setTitle("Back", for: .normal)
//        backbutton.setTitleColor(backbutton.tintColor, for: .normal) // You can change the TitleColor
//        backbutton.addTarget(self, action: Selector("backAction"), for: .touchUpInside)
//
//            self.navigationItem.leftBarButtonItem = UIBarButtonItem(customView: backbutton)

       // navigationItem.backButtonTitle = "X"


    }
    
//    func backAction() -> Void {
//        self.navigationController?.popViewController(animated: true)
//    }
    
    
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
    
    
    @IBAction func back(_ sender: Any) {
   // self.navigationController?.popViewController(animated: true)
        self.dismiss(animated: true, completion: nil)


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

    
    @IBAction func whats(_ sender: Any) {
        UIApplication.shared.open(URL(string: "https://wa.me/201007199833")!)

    }
    
 
    @IBAction func Facegrop(_ sender: Any) {
        UIApplication.shared.open(URL(string: "https://www.facebook.com/groups/2242593432733651")!)

    }
    
    @IBAction func facePage(_ sender: Any) {
        UIApplication.shared.open(URL(string: "https://m.facebook.com/elshorouk.city.union")!)

    }
    
    @IBAction func telegrame(_ sender: Any) {
        UIApplication.shared.open(URL(string: "https://t.me/ahlelshorouk")!)

    }
    
    
    @IBAction func instgrame(_ sender: Any) {
        
        UIApplication.shared.open(URL(string: "https://www.instagram.com/ahl_el_shorouk/")!)

    }
    
    
    @IBAction func Gmail(_ sender: Any) {
        
        let mailComposeViewController = configuredMailComposeViewController()
        if MFMailComposeViewController.canSendMail() {
            self.present(mailComposeViewController, animated: true, completion: nil)
        } else {
            self.showSendMailErrorAlert()
        }
        
    }
    
    // emaiil send
    
    func configuredMailComposeViewController() -> MFMailComposeViewController {
        
        
            let mailComposerVC = MFMailComposeViewController()
            mailComposerVC.mailComposeDelegate = self
        // Extremely important to set the --mailComposeDelegate-- property, NOT the --delegate-- property
    
            mailComposerVC.setToRecipients(["admin@ahlelshorouk.com"])
      //      mailComposerVC.setToRecipients(["abdelmgeeed1@gmail.com"])
            mailComposerVC.setSubject("Sending you From Ahl Elshorouk App ... ")
        //  mailComposerVC.setMessageBody("Sending e-mail in-app is not so bad!", isHTML: false)
        //    mailComposerVC.setMessageBody(userMassage.text, isHTML: false)
    
            return mailComposerVC
        }
    
        func showSendMailErrorAlert() {
            let sendMailErrorAlert = UIAlertView(title: "Could Not Send Email", message: "Your device could not send e-mail.  Please check e-mail configuration and try again.", delegate: self, cancelButtonTitle: "OK")
            sendMailErrorAlert.show()
        }
    
        // MARK: MFMailComposeViewControllerDelegate Method
        func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
            controller.dismiss(animated: true, completion: nil)
       }

    
}
