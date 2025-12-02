//
//  InsideDalil.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 02/07/2021.
//




import UIKit
import GoogleMobileAds

class InsideDalil: UIViewController , GADFullScreenContentDelegate {
    
    @IBOutlet weak var insideDalil: UITableView!
    //  var ONEOFTHEMM: Cattt?
    var ONEOFTHEMM: [Cattt] = []
    var Idarray = [String]()
    
    private var interstitial: GADInterstitialAd?
    private let banner :GADBannerView = {
        
        let banner = GADBannerView()
        banner.adUnitID = "ca-app-pub-1301460283904706/3922675120"
        
        banner.load(GADRequest())
        banner.backgroundColor = .secondarySystemBackground
        return banner
        
        
    }()
    
    var Fhrs = ["جهاز مدينة الشروق", "خطوط الأتوبيسات", "مرور وشرطة" , "كهرباء وانارة", "مياه و صرف صحي", "مطافى" , " نظافة وغاز", "صحة وتطعيمات", "الشهر العقارى والسجل المدنى", "سنترال وبريد الشروق"]
    
    
    var tasok = [
        
        "جواهرجية" ,
        "مستلزمات طبية ومستحضرات تجميل" ,
        "مولات" ,
        "هايبر وسوبر ماركت" ,
        "مطاعم وكافيهات وعصائر" ,
        "لحوم وطيور" ,
        "أفران وحلواني" ,
        "فاكهة و خضروات" ,
        "منتجات ألبان ومثلجات" ,
        "نظارات و بصريات" ,
        "اكسسوارات وهدايا ولعب أطفال" ,
        "إليكترونيات" ,
        "ملابس وأحذية"
        
        
    ]
    
    
    
    var Health = [
        
        "عيادات المخ والأعصاب" ,
        "عيادات بيطرية" ,
        "عيادات علاج طبيعي" ,
        "عيادات كلي ومسالك بولية" ,
        "مراكز تجميل" ,
        "عيادات الجراحة العامة والمناظير" ,
        "مستشفيات ومجمع عيادات" ,
        "صيدليات" ,
        "أشعة وتحاليل" ,
        "عيادات طب الأطفال" ,
        "عيادات نسا وولادة" ,
        "عيادات طب وجراحة الفم والأسنان" ,
        "عيادات جلدية وأمراض تناسلية" ,
        "عيادات باطنة" ,
        "عيادات عظام" ,
        "عيادات العيون والرمد" ,
        "عيادات أنف وأذن وحنجرة" ,
        "عيادات أمراض السمنة والنحافة" ,
        
    ]
    
    
    
    var Tarfih = [
        
        "نوادي وصالات رياضية" ,
        "حدائق وملاهي" ,
        "سينمات ومسارح" ,
        "سفر وسياحة" ,
        "قاعات مناسبات" ,
        
        
    ]
    
    var learn = [
        
        
        "جامعات ومعاهد" ,
        "مدارس" ,
        "حضانات" ,
        "مكتبات" ,
        
        
    ]
    
    var money = [
        
        "بنوك",
        "ماكينات الصراف الآلي ATM",
        
        
    ]
    
    var cars = [
        
        
        "مراكز بيع وصيانة",
        "كهربائي ميكانيكي وكاوتش",
        "قطع غيار وإكسسوار",
        "محطات البنزين"
        
        
        
        
    ]
    
    var home = [
        
        "سباك",
        "كهربائي",
        "مغسلة ومكوجي",
        "أثاث ومفروشات وديكور",
        "أجهزة منزلية وكهربائية",
        "مستلزمات وخدمات المنزل",
        "مراكز بيع و صيانة"
        
        
    ]
    
    var hdyakWeBsin = [
        
        
        "نباتات زينة ومستلزمات حدائق",
        "لاندسكيب وحمامات سباحة",
        
        
    ]
    
    var mgalatmtnoa = [
        
        "حيوانات أليفة وطيور زينة",
        "دور عبادة",
        "جمعيات خيرية وخدمات الحج والعمرة",
        "شركات وهيئات",
        "ميادين ومحطات الأتوبيس"
        
    ]
    
    var khdmatSh5sya = [
        
        "مدرسين",
        "حلاق وكوافير ومصممي مكياج",
        "ترزي وخياطة ومصممي أزياء",
        "صنايعيه وحرفيين",
        "محامين",
        "ليموزين ومواصلات",
        "مأذون شرعي"
        
    ]
    
    var isnh2atWwe3karat = [
        
        "شركات عقارية",
        "معارض و شركات البناء والتشطيب",
        "نقاش ومبلط وحداد",
        "حدايد وبويات"
        
    ]
    
    
    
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
        
        navigationController?.navigationBar.tintColor = .white
        
        print("EGGGGGG\(ONEOFTHEMM)")
        
        
        for one in ONEOFTHEMM {
            
            print("XDXDXDX\(one.id)")
            
        }
        
        
        
        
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
        
        banner.rootViewController = self
        view.addSubview(banner)
        
        // self.navigationItem.title = "Your Title"
        insideDalil.tableFooterView = UIView()
        
        
    print("ArkamArrayMnGoa \(UserDefaults.standard.integer(forKey: "GetNumber"))")
        
        
        
        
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
    
    
    //    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
    //         if (segue.identifier == "Go") {
    //                // initialize new view controller and cast it as your view controller
    //             let WebViewController = segue.destination as! DalilViewController
    //
    //            let indexPath = self.insideDalil.indexPathForSelectedRow
    //
    //
    //
    //            }
    //        }
    
    // This function is called before the segue
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        if segue.identifier == "Done" {
            // get a reference to the second view controller
            
            //  self.navigationController?.popViewController(animated: true)
            if let indexPath = insideDalil.indexPathForSelectedRow {
                let secondViewController = segue.destination as! DalilWebview
                
                
                secondViewController.Fhrs = Fhrs.count
                secondViewController.tasok = tasok.count
                secondViewController.Health = Health.count
                secondViewController.Tarfih = Tarfih.count
                secondViewController.learn = learn.count
                secondViewController.money = money.count
                secondViewController.cars = cars.count
                secondViewController.home = home.count
                secondViewController.hdyakWeBsin = hdyakWeBsin.count
                secondViewController.mgalatmtnoa = mgalatmtnoa.count
                secondViewController.khdmatSh5sya = khdmatSh5sya.count
                secondViewController.isnh2atWwe3karat = isnh2atWwe3karat.count
                
                
                
                secondViewController.receivedDatasingle = indexPath.row
            }
            // set a variable in the second view controller with the data to pass
            // secondViewController.receivedData = "hello"
        }
        
    }
}






extension InsideDalil :  UITableViewDataSource , UITableViewDelegate {
    
    
    // MARK: - Table View delegate methods ---------- >
    
    func numberOfSections(in tableView: UITableView) -> Int {
        //  return min(Names.count, Images.count)
        return 1
    }
    
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        
           // return ONEOFTHEMM.count
        
        if (UserDefaults.standard.integer(forKey: "GetNumber") == 0){

            return Fhrs.count




        }

        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 1) {

            return tasok.count


        }

        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 2) {

            return Health.count


        }

        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 3) {

            return Tarfih.count


        }


        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 4) {

            return learn.count


        }


        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 5) {

            return money.count


        }


        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 6) {

            return cars.count


        }

        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 7) {

            return home.count


        }

        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 8) {

            return hdyakWeBsin.count


        }


        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 9) {

            return mgalatmtnoa.count


        }


        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 10) {

            return khdmatSh5sya.count


        }


        else {

            return isnh2atWwe3karat.count


        }
        
        
        
    }
    
    
    
    
    
    // Make the background color show through
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = UIView()
        headerView.backgroundColor = UIColor.clear
        return headerView
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "insideDalilCellTableViewCell", for: indexPath) as! insideDalilCellTableViewCell
        
        
        // add border and color
        //  cell.backgroundColor = UIColor.init(cgColor: )
        cell.layer.borderColor = UIColor.gray.cgColor
        cell.layer.borderWidth = 0.5
        cell.layer.cornerRadius = 15
        cell.clipsToBounds = true
        
        
        UserDefaults.standard.setValue(indexPath.row, forKey: "ArrayCount")
        
        // configure Cill
        //  cell.NAmeInside?.text = ONEOFTHEMM[0].title_ar
        
     //   cell.NAmeInside?.text = ONEOFTHEMM[indexPath.row].title_ar
      //  print("Yastaa\(ONEOFTHEMM[indexPath.row].id)")
        
        

        if (UserDefaults.standard.integer(forKey: "GetNumber") == 0){

            cell.NAmeInside?.text = Fhrs[indexPath.row]

        }

        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 1) {


            cell.NAmeInside?.text = tasok[indexPath.row]

        }

        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 2) {


            cell.NAmeInside?.text = Health[indexPath.row]


        }

        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 3) {


            cell.NAmeInside?.text = Tarfih[indexPath.row]

        }


        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 4) {



            cell.NAmeInside?.text = learn[indexPath.row]


        }


        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 5) {


            cell.NAmeInside?.text = money[indexPath.row]

        }


        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 6) {


            cell.NAmeInside?.text = cars[indexPath.row]


        }

        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 7) {


            cell.NAmeInside?.text = home[indexPath.row]


        }

        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 8) {


            cell.NAmeInside?.text = hdyakWeBsin[indexPath.row]

        }


        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 9) {

            cell.NAmeInside?.text = mgalatmtnoa[indexPath.row]


        }


        else if (UserDefaults.standard.integer(forKey: "GetNumber") == 10) {


            cell.NAmeInside?.text = khdmatSh5sya[indexPath.row]

        }


        else {


            cell.NAmeInside?.text = isnh2atWwe3karat[indexPath.row]

        }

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
        
        
        return 10
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 55
    }
    
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        
        UserDefaults.standard.setValue(indexPath.row, forKey: "ArraySingleItem")
        

        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "DalilWebview") as? DalilWebview {
            // self.present(desVC, animated: true)
            self.navigationController?.pushViewController(desVC, animated: true)


        }
        
//                let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
//                if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "lastPost") as? lastPost {
//                    desVC.Tttitle = ONEOFTHEMM[indexPath.row].id!
//                    desVC.OPenLAstDeatils = "Last"
//                  //  desVC.Adress = ONEOFTHEMM[indexPath.row].desc_ar!
//                  //  desVC.titleImage = ONEOFTHEMM[indexPath.row].pic
//                 // self.present(desVC, animated: true)
//                    self.navigationController?.pushViewController(desVC, animated: true)
//
//
//                }
        
        
    }
    
    
    
    
    
}


