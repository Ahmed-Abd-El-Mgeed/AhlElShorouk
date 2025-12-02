//
//  CAT.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 11/10/2021.
//


import Foundation



// MARK: - Welcome
struct CAT: Codable {
    let status: String?
    let error: Bool?
    let message: String?
    let data: DataClasss?
}

// MARK: - DataClass
struct DataClasss: Codable {
    let cats: [Cat]?
}

// MARK: - Cat
struct Cat: Codable {
    let id, cid, titleAr, pic: String?
    let descAr, keywordAr: String?
    let type: TypeEnum?
    let urlTitleAr, tarteb: String?
    let subCats: [Catt]?

    enum CodingKeys: String, CodingKey {
        case id, cid
        case titleAr = "title_ar"
        case pic
        case descAr = "desc_ar"
        case keywordAr = "keyword_ar"
        case type
        case urlTitleAr = "url_title_ar"
        case tarteb
        case subCats = "sub_cats"
    }
}

// MARK: - DatASub
struct Catt: Codable {
    
    let id: String?
    let cid: String?
    let title_ar: String?
    let pic: String?
    let desc_ar: String?
    let keyword_ar: String?
    let type: String?
    let url_title_ar: String?
    let tarteb: String?
    
    
    enum CodingKeys: String, CodingKey {
        case id, cid
        case title_ar = "title_ar"
        case pic
        case desc_ar = "desc_ar"
        case keyword_ar = "keyword_ar"
        case type
        case url_title_ar = "url_title_ar"
        case tarteb
       
    }
    
}


enum TypeEnum: String, Codable {
    case job = "job"
}

//
//// MARK:
//struct CAT: Codable {
//    let status: String?
//    let error: Bool?
//    let message: String?
//    let data: DataClas?
//}
//
//// MARK: - DataClass
//struct DataClas: Codable {
//    let cats: [Cat]?
//}
//
//// MARK: - Cat
//struct Cat: Codable {
//    let id, cid, titleAr: String?
//    let pic: String?
//    let descAr, keywordAr: String?
//    let type: TypeEnum?
//    let urlTitleAr, tarteb: String?
//    let subCats: [Cat]?
//
//    enum CodingKeys: String, CodingKey {
//        case id, cid
//        case titleAr = "title_ar"
//        case pic
//        case descAr = "desc_ar"
//        case keywordAr = "keyword_ar"
//        case type
//        case urlTitleAr = "url_title_ar"
//        case tarteb
//        case subCats = "sub_cats"
//    }
//}
//
//enum TypeEnum: String, Codable {
//    case dir = "dir"
//}
