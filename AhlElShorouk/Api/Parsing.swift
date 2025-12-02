//
//  Parsing.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 30/09/2021.
//


import UIKit
import Alamofire

public class Parsing {
    
    
    //Get response from server {TRUE or FALSE}
//    static func getResponse(jsonData: DataResponse<Any>?) -> Bool {
//
//        var response: Bool = false
//
//        do{
//            let resultObject = try JSONDecoder().decode(Response.self, from: (jsonData?.data!)!)
//            if resultObject.response {
//                response = true
//            }else{
//                response = false
//            }
//        }catch {
//            print("Error: \(error)")
//        }
//
//        return response
//    }
    
    static func parseNews(jsonData: DataResponse<Any>?) -> NEWSMODEL? {
        
        var user: NEWSMODEL?
        do{
            user = try JSONDecoder().decode(NEWSMODEL.self, from: (jsonData?.data!)!)
            
        }catch {
            print("Error: \(error)")
        }
        guard let data = user else {
            return nil
        }
        return data
    }




static func parseJobs(jsonData: DataResponse<Any>?) -> CAT? {
    
    var user: CAT?
    do{
        user = try JSONDecoder().decode(CAT.self, from: (jsonData?.data!)!)
        
    }catch {
        print("Error: \(error)")
    }
    guard let data = user else {
        return nil
    }
    return data
 }
    
    
    static func parseMaboba(jsonData: DataResponse<Any>?) -> MabobaModel? {
        
        var user: MabobaModel?
        do{
            user = try JSONDecoder().decode(MabobaModel.self, from: (jsonData?.data!)!)
            
        }catch {
            print("Error: \(error)")
        }
        guard let data = user else {
            return nil
        }
        return data
     }
    
    
    static func parseLastPost(jsonData: DataResponse<Any>?) -> LastPostModel? {
        
        var user: LastPostModel?
        do{
            user = try JSONDecoder().decode(LastPostModel.self, from: (jsonData?.data!)!)
            
        }catch {
            print("Error: \(error)")
        }
        guard let data = user else {
            return nil
        }
        return data
     }
    
    
}

