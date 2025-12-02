//
//  WzayEf.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 09/07/2021.
//

import UIKit
import GoogleMobileAds

class WzayEf: UIViewController , GADFullScreenContentDelegate {

    @IBOutlet weak var WzayefF: UITableView!
    
    private var interstitial: GADInterstitialAd?
    
    
    
    var DataJobs: CAT?
    var ONEOFTHEMM: [Cat] = []
    var ONEOFTHEM: [Catt] = []

    private let banner :GADBannerView = {
        
        let banner = GADBannerView()
        banner.adUnitID = "ca-app-pub-1301460283904706/3922675120"

        banner.load(GADRequest())
        banner.backgroundColor = .secondarySystemBackground
        return banner
        
        
    }()
    var WzayefArray = [
        
        "وظائف مال ومحاسبة" ,
        "وظائف متنوعة" ,
        "وظائف تعليم وتدريس" ,
        "وظائف صحافة واعلام" ,
        "وظائف طب وصحة" ,
        "وظائف هندسة وإنشاءات" ,
        "وظائف تكنولوجيا" ,
        "وظائف قانونية واستشارية" ,
        "إدارية وإشرافية ومكتبية" ,
        "وظائف بيع وتسويق" ,
        "وظائف حرفية وتقنية" ,
        "وظائف خدمية"
        
        
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()

        WzayefF.tableFooterView = UIView()
        banner.rootViewController = self
        view.addSubview(banner)
        
        getJobs()
        
  
        //ca-app-pub-1301460283904706/4138552276
        let request = GADRequest()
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
    
    func getJobs(){
  
        showLoadingView(on: self.view)
        jobApi.jobs( view: self.view) {  (error, success, list) in
        self.hideLoadingView()
            if error != nil || !success {
                
                return
            }
            self.DataJobs = list
            let JOBARRData = self.DataJobs?.data
            let JOBARR = JOBARRData?.cats
            let SubCat = JOBARR?[0].subCats
            self.ONEOFTHEM = SubCat!
            self.WzayefF?.reloadData()
            
            
        }
    }

}


extension WzayEf :  UITableViewDataSource , UITableViewDelegate {
 
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {

        return ONEOFTHEM.count
 
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = UIView()
        headerView.backgroundColor = UIColor.clear
        return headerView
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "azayefCell", for: indexPath) as! WzayefViewCell
        
        
        cell.layer.borderColor = UIColor.gray.cgColor
        cell.layer.borderWidth = 0.5
        cell.layer.cornerRadius = 15
        cell.clipsToBounds = true
        
        // configure Cill
        cell.tag = indexPath.row
        cell.Name.text = ONEOFTHEM[indexPath.row].title_ar
  
        return cell
    }
    
    
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath)
    {
        let verticalPadding: CGFloat = 10
        
        let maskLayer = CALayer()
        maskLayer.cornerRadius = 10
        maskLayer.backgroundColor = UIColor.black.cgColor
        maskLayer.frame = CGRect(x: cell.bounds.origin.x, y: cell.bounds.origin.y, width: cell.bounds.width, height: cell.bounds.height).insetBy(dx: 0, dy: verticalPadding/2)
        cell.layer.mask = maskLayer
    }
    
    //   Set the spacing between sections
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        
        return 20
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 55
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        
                UserDefaults.standard.setValue(indexPath.row, forKey: "ArraySingeWzayef")
//                let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
//                let newViewController = storyBoard.instantiateViewController(withIdentifier: "WzayefFrom") as! WzayefFrom
//                newViewController.modalPresentationStyle = .fullScreen
//                // self.present(newViewController, animated: true, completion: nil)
//                self.navigationController?.pushViewController(newViewController, animated: true)
        
        
//        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
//        if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "wzayefTest") as? wzayefTest {
//            desVC.Tttitle = ONEOFTHEM[indexPath.row].title_ar
//            desVC.titleImage = ONEOFTHEM[indexPath.row].pic
//         // self.present(desVC, animated: true)
//            self.navigationController?.pushViewController(desVC, animated: true)
//        
//        
        
   // }
    
    
    
 }


}
