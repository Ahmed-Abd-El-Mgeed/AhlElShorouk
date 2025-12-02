//
//  DalilViewController.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 01/07/2021.
//

import UIKit
import GoogleMobileAds


class DalilViewController: UIViewController  ,  GADFullScreenContentDelegate {
    
    
    var DataMboba: MabobaModel?
    var ONEOFTHEM: [CaTT] = []
    
    
    
    var Names = ["فهرس ومعلومات", "تسوق", "صحة" , " ترفيه", "تعليم", "أموال" , " السيارة", "المنزل", "الحدائق وحمامات السباحة"  , " مجالات متنوعة", "خدمات شخصية", "إنشاءات وعقارات"  ]
    var Images = ["6843091", "7023967", "2639761"]
    private var interstitial: GADInterstitialAd?

    private let banner :GADBannerView = {
        
        let banner = GADBannerView()
        banner.adUnitID = "ca-app-pub-1301460283904706/3922675120"

        banner.load(GADRequest())
        banner.backgroundColor = .secondarySystemBackground
        return banner
        
        
    }()
    
    @IBOutlet weak var Daliltable: UITableView!
    
    var arraySingleNum = Int()
    
    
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
   
        
     //   navigationItem.backButtonTitle = ""
        Daliltable.tableFooterView = UIView()
        banner.rootViewController = self
      //  view.addSubview(banner)
        
//        let request = GADRequest()
//        GADInterstitialAd.load(withAdUnitID:"ca-app-pub-1301460283904706/4138552276",
//                                    request: request,
//                          completionHandler: { [self] ad, error in
//                            if let error = error {
//                              print("Failed to load interstitial ad with error: \(error.localizedDescription)")
//                              return
//                            }
//                            interstitial = ad
//                            interstitial?.present(fromRootViewController: self)
//                            interstitial?.fullScreenContentDelegate = self
//
//                          })
        
        print("Ggggggg\(arraySingleNum)")
     //   print("ZZZZZZZZ\(receivedData)")
        
        getDalil()
        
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
    
    
    
    func getDalil(){
  
        showLoadingView(on: self.view)
        DalilApi.Dalil( view: self.view) {  (error, success, list) in
        self.hideLoadingView()
            if error != nil || !success {
                
                return
            }
            self.DataMboba = list
            let JOBARRData = self.DataMboba?.data
            let JOBARR = JOBARRData?.cats
            
          //  let SubCat = JOBARR?[0].subCats
            
            self.ONEOFTHEM = JOBARR!
            self.Daliltable?.reloadData()
            
            
        }
    }

    
}



extension DalilViewController :  UITableViewDataSource , UITableViewDelegate {
    
    
    // MARK: - Table View delegate methods
    
    func numberOfSections(in tableView: UITableView) -> Int {
        //  return min(Names.count, Images.count)
        return 1
    }
    
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        //        return  min(Names.count, Images.count)
        return ONEOFTHEM.count
    }
    
    
    
    
    
    
    // Make the background color show through
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = UIView()
        headerView.backgroundColor = UIColor.clear
        return headerView
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "DalilCell", for: indexPath) as! DalelCell
        
        
        // add border and color
        //  cell.backgroundColor = UIColor.init(cgColor: )
        cell.layer.borderColor = UIColor.gray.cgColor
        cell.layer.borderWidth = 0.5
        cell.layer.cornerRadius = 15
        cell.clipsToBounds = true

        
        //configure cell
        
        cell.NAme?.text = ONEOFTHEM[indexPath.row].titleAr
        
        
        
        
        return cell
    }
    
    
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath)
    {
        let verticalPadding: CGFloat = 10
        
        let maskLayer = CALayer()
        maskLayer.cornerRadius = 10    //if you want round edges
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
        

        
        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "InsideDalil") as? InsideDalil {
           desVC.ONEOFTHEMM = ONEOFTHEM[indexPath.row].subCats!
            UserDefaults.standard.set(indexPath.row, forKey: "GetNumber")
         // self.present(desVC, animated: true)
            self.navigationController?.pushViewController(desVC, animated: true)

        
    }
        
        
        
    }
    
    
    
    
    
    
    
    func openViewControllerBasedOnIdentifier(_ strIdentifier:String){
        let destViewController : UIViewController = self.storyboard!.instantiateViewController(withIdentifier: strIdentifier)
        
        let topViewController : UIViewController = self.navigationController!.topViewController!
        
        if (topViewController.restorationIdentifier! == destViewController.restorationIdentifier!){
            print("Same VC")
        } else {
            self.navigationController!.pushViewController(destViewController, animated: true)
        }
    }
    
    
}







//
//        if indexPath.row == 0 {
//
//        let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
//        let newViewController = storyBoard.instantiateViewController(withIdentifier: "InsideDalil") as! InsideDalil
//        newViewController.modalPresentationStyle = .fullScreen
//       // self.present(newViewController, animated: true, completion: nil)
//        self.navigationController?.pushViewController(newViewController, animated: true)
//
//        }



//        var number = indexPath.row
//
//        while number <= indexPath.row {
//            print(number)
//
//            if (number == 0) {
//
//                        let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
//                        let newViewController = storyBoard.instantiateViewController(withIdentifier: "InsideDalil") as! InsideDalil
//                        newViewController.modalPresentationStyle = .fullScreen
//                       // self.present(newViewController, animated: true, completion: nil)
//                        self.navigationController?.pushViewController(newViewController, animated: true)
//
//            }
//            number += 1
//        }

