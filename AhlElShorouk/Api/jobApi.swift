//
//  jobApi.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 13/10/2021.
//



import Foundation
import Alamofire

class jobApi : NSObject {
    
    class func jobs( view: UIView ,completion: @escaping (_ error: Error?, _ success: Bool,_ menu: CAT?)->Void) {
        
   
        
        let url = "http://ahlelshorouk.com/api/data/cats/job"
        
        print("menu urrl \(url)")
        
        Alamofire.request(url, method: .get, encoding: URLEncoding.default, headers: nil)
            .validate(statusCode: 200..<800)
            .responseJSON { response in
                
                switch response.result
                {
                case .failure(let error):
                    completion(error, false, nil)
                    print(error)
                case .success( _):
                    print("Jobs list \(String(describing: response.result.value))")
                    if let model = Parsing.parseJobs(jsonData: response) {
                            
//                        guard let data = model.data else{
//                            completion(nil, false, nil)
//                            return
//                        }
//
//                        guard let list = data.latest else {
//                                completion(nil, false, nil)
//                                return
//                            }
                        
                             print("XD")
                            completion(nil, true, model)
                           
                        }else{
                            print("Failed")
                            completion(nil, false, nil)
                        }
                  
                }
        }
     }
   }


