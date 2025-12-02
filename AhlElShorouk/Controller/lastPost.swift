//
//  lastPost.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 28/11/2021.
//

import UIKit
import Alamofire
import AlamofireImage
import GoogleMobileAds


class lastPost: UIViewController , GADFullScreenContentDelegate {
    
    var ONEOFTHEM: [Latesttt] = []
    var DataNES: LastPostModel?
    var Tttitle = ""
    var Adress = ""
    var which = 0
    
    var OPenLAstDeatils :String?
    
    @IBOutlet weak var lastTable: UITableView!
    
    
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
        
      //  print("DDDDD\(Adress)")
        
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
        
        let request = GADRequest()
        // ca-app-pub-1301460283904706/4138552276
        GADInterstitialAd.load(withAdUnitID:"",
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
        
        print(Tttitle)
        
        if which == 0 {
            
            getLastInDalil()
        } else {
            
            getlastInMaboba()
        }
        
      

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

    
    
    
    func getLastInDalil(){
  
        showLoadingView(on: self.view)
        lastPostApi.Last(Id: Tttitle, view: self.view) {  (error, success, list) in
        self.hideLoadingView()
            if error != nil || !success {
                
                return
            }
            self.DataNES = list
            let oneE = self.DataNES?.data
            let tow = oneE?.posts
            self.ONEOFTHEM = tow!
            self.lastTable?.reloadData()
            
            
        }
    }
    
    func getlastInMaboba(){
  
        showLoadingView(on: self.view)
        lastPostApi.LastMaboba(Id: Tttitle, view: self.view) {  (error, success, list) in
        self.hideLoadingView()
            if error != nil || !success {
                
                return
            }
            self.DataNES = list
            let oneE = self.DataNES?.data
            let tow = oneE?.posts
            self.ONEOFTHEM = tow!
            self.lastTable?.reloadData()
            
            
        }
    }
 

}



extension lastPost :  UITableViewDataSource , UITableViewDelegate {
    
    // MARK: - Table View delegate methods
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    // There is just one row in every section
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.ONEOFTHEM.count
    }
    
    
    
    // Make the background color show through
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = UIView()
        headerView.backgroundColor = UIColor.clear
        return headerView
    }
    
    // Set the spacing between sections
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 10
    }
    
    
    // create a cell for each table view row
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "lastPostCell", for: indexPath) as! lastPostCell
        
        // add border and color
        cell.backgroundColor = UIColor.white
       //   cell.layer.borderColor = UIColor.gray.cgColor
      //  cell.layer.borderWidth = 1
        cell.layer.cornerRadius = 8
        cell.clipsToBounds = true
        
        
        cell.tag = indexPath.row
        cell.titleLast.text = ONEOFTHEM[indexPath.row].titleAr
        cell.adrees.text = ONEOFTHEM[indexPath.row].addressAr
        Alamofire.request("\(ONEOFTHEM[indexPath.row].pic)").responseImage { response in
            debugPrint(response)
            
            if let imageE = response.result.value {
                cell.ImagEe.image = imageE
                
            }
        }
        print("CCCCCCCCC\(self.ONEOFTHEM[indexPath.row].pic)")
        print("imperssive\(self.ONEOFTHEM.count)")
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 350
    }
    
    // method to run when table view cell is tapped
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // note that indexPath.section is used rather than indexPath.row
        print("You tapped cell number \(indexPath.section).")
        
        if OPenLAstDeatils == "Last" {
            
            let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
            if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "LastPostDetails") as? LastPostDetails {
                desVC.Tttitle = ONEOFTHEM[indexPath.row].textAr
                desVC.Tiiit = ONEOFTHEM[indexPath.row].descAr
                
                desVC.titleImage = ONEOFTHEM[indexPath.row].pic
                desVC.pic1 = ONEOFTHEM[indexPath.row].pic1
                desVC.pic2 = ONEOFTHEM[indexPath.row].pic2
                desVC.pic3 = ONEOFTHEM[indexPath.row].pic3
                desVC.pic4 = ONEOFTHEM[indexPath.row].pic4
                desVC.pic5 = ONEOFTHEM[indexPath.row].pic5
                desVC.pic6 = ONEOFTHEM[indexPath.row].pic6
                desVC.pic7 = ONEOFTHEM[indexPath.row].pic7
                desVC.pic8 = ONEOFTHEM[indexPath.row].pic8
                desVC.pic9 = ONEOFTHEM[indexPath.row].pic9
                desVC.pic10 = ONEOFTHEM[indexPath.row].pic10
                
                desVC.phone = ONEOFTHEM[indexPath.row].tel
                desVC.adress = ONEOFTHEM[indexPath.row].addressAr
                desVC.lat = ONEOFTHEM[indexPath.row].lat2
                desVC.long = ONEOFTHEM[indexPath.row].lng2
                desVC.faceBook = ONEOFTHEM[indexPath.row].fb
                
             //   self.present(desVC, animated: true)
                self.navigationController?.pushViewController(desVC, animated: true)
            }
            
        } else {
            
            
            let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
            if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "newDetails") as? newDetails {
                desVC.Tttitle = ONEOFTHEM[indexPath.row].textAr
                desVC.titleImage = ONEOFTHEM[indexPath.row].pic

                //   self.present(desVC, animated: true)
                self.navigationController?.pushViewController(desVC, animated: true)
            
            
        }
     }
   }
}
