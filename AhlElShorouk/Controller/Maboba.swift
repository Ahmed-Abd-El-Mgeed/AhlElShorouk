//
//  Maboba.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 08/07/2021.
//

import UIKit
import GoogleMobileAds
import WebKit

class Maboba: UIViewController , GADFullScreenContentDelegate {
    
    private var interstitial: GADInterstitialAd?
    
    var DataMboba: MabobaModel?
    var ONEOFTHEM: [Cattt] = []
    


    private let banner :GADBannerView = {
        
    //    "ca-app-pub-3940256099942544/2934735716"
        let banner = GADBannerView()
        banner.adUnitID = "ca-app-pub-1301460283904706/3922675120"

        banner.load(GADRequest())
        banner.backgroundColor = .secondarySystemBackground
        return banner
        
        
    }()
    
    
    var MabobaArray = [
        
        "سيارات" ,
        "عقارات للإيجار" ,
        "عقار للبيع" ,
        
        "معروض للبيع" ,
        "تشطيبات وديكورات"
        
        
]
    
    
    
    
    @IBOutlet weak var MabobA: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationController?.navigationBar.tintColor = .white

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
        
        getMamoba()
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
        
        MabobA.tableFooterView = UIView()
 
        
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
    
    // This function is called before the segue
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
         
        if segue.identifier == "Try" {
         // get a reference to the second view controller
         
       //  self.navigationController?.popViewController(animated: true)
            if let indexPath = MabobA.indexPathForSelectedRow {
                let secondViewController = segue.destination as! mabobaWWebview
    
                secondViewController.selectetNum = indexPath.row
            }
         
        }
     }
    
    
    func getMamoba(){
  
        showLoadingView(on: self.view)
        MabobaApi.Maboba( view: self.view) {  (error, success, list) in
        self.hideLoadingView()
            if error != nil || !success {
                
                return
            }
            self.DataMboba = list
            let JOBARRData = self.DataMboba?.data
            let JOBARR = JOBARRData?.cats
            let SubCat = JOBARR?[0].subCats
            self.ONEOFTHEM = SubCat!
            self.MabobA?.reloadData()
            
            
        }
    }
        
    
}
    

extension Maboba :  UITableViewDataSource , UITableViewDelegate {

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
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "MabobaCell", for: indexPath) as! MabobaViewCell
        
        
        cell.layer.borderColor = UIColor.gray.cgColor
        cell.layer.borderWidth = 0.5
        cell.layer.cornerRadius = 15
        cell.clipsToBounds = true
        
        
        
        
        // configure Cill
        
        cell.NAme?.text = ONEOFTHEM[indexPath.row].title_ar
        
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
        
        
//        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
//        if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "lastPost") as? lastPost {
//            desVC.Tttitle = ONEOFTHEM[indexPath.row].id!
//            desVC.which = 1
//          //  desVC.titleImage = ONEOFTHEMM[indexPath.row].pic
//         // self.present(desVC, animated: true)
//            self.navigationController?.pushViewController(desVC, animated: true)
//        }
        
        
        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "mabobaWWebview") as? mabobaWWebview {
            desVC.selectetNum = indexPath.row
            self.navigationController?.pushViewController(desVC, animated: true)
        }
    
 }


}
