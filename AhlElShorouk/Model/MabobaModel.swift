//
//  MabobaModel.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 13/10/2021.
//

import Foundation



// MARK: - Welcome
struct MabobaModel: Codable {
    let status: String?
    let error: Bool?
    let message: String?
    let data: DataClassss?
}

// MARK: - DataClass
struct DataClassss: Codable {
    let cats: [CaTT]?
}

// MARK: - Cat
struct CaTT: Codable {
    let id, cid, titleAr, pic: String?
    let descAr, keywordAr: String?
    let type: String?
    let urlTitleAr, tarteb: String?
    let subCats: [Cattt]?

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
struct Cattt: Codable {
    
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

