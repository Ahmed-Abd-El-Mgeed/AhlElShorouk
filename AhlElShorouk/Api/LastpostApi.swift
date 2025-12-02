//
//  LastpostApi.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 28/11/2021.
//


import Foundation
import Alamofire

class lastPostApi : NSObject {
    
    class func Last( Id :String , view: UIView ,completion: @escaping (_ error: Error?, _ success: Bool,_ menu: LastPostModel?)->Void) {

        let url = "http://ahlelshorouk.com/api/data/posts/dir/\(Id)/"
        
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
                    print("Maboba list \(String(describing: response.result.value))")
                    if let model = Parsing.parseLastPost(jsonData: response) {
                            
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
    
    
    
    
    class func LastMaboba( Id :String , view: UIView ,completion: @escaping (_ error: Error?, _ success: Bool,_ menu: LastPostModel?)->Void) {

        let url = "http://ahlelshorouk.com/api/data/posts/classifieds/\(Id)/"
        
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
                    print("Maboba list \(String(describing: response.result.value))")
                    if let model = Parsing.parseLastPost(jsonData: response) {
                            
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


