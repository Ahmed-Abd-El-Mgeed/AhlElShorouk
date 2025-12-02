//
//  NewsModel.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 28/09/2021.
//

import Foundation


// MARK: - Welcome
struct NEWSMODEL: Codable {
    let status: String?
    let error: Bool?
    let message: String?
    let data: DataClass?
}

// MARK: - DataClass
struct DataClass: Codable {
    let latest, posts: [Latest]?
}

// MARK: - Latest
struct Latest: Codable {
    let id, titleAr: String?
    let pic: String?
    let textAr, descAr, keywordAr, active: String?
    let date, views, urlTitleAr: String?
    let type: String?
    let pic1, pic2, pic3, pic4: String?
    let pic5, pic6, pic7: String?
    let pic8, pic9, pic10: String?
    let lat2: Lat2?
    let lng2: Lng2?

    enum CodingKeys: String, CodingKey {
        case id
        case titleAr = "title_ar"
        case pic
        case textAr = "text_ar"
        case descAr = "desc_ar"
        case keywordAr = "keyword_ar"
        case active, date, views
        case urlTitleAr = "url_title_ar"
        case type, pic1, pic2, pic3, pic4, pic5, pic6, pic7, pic8, pic9, pic10, lat2, lng2
    }
}

enum Lat2: String, Codable {
    case empty = ""
    case the3011069150603958 = "30.11069150603958"
    case the30136516984265466 = "30.136516984265466"
    case the3013926342247702 = "30.13926342247702"
    case the30143048928239796 = "30.143048928239796"
    case the3015316302653498 = "30.15316302653498"
    case the30154126265093772 = "30.154126265093772"
    case the30154605101157617 = "30.154605101157617"
    case the30161946006992558 = "30.161946006992558"
    case the30166102119852905 = "30.166102119852905"
    case the30166346032148653 = "30.166346032148653"
    case the30171913271056322 = "30.171913271056322"
    case the3017317006715456 = "30.17317006715456"
    case the30173318470063865 = "30.173318470063865"
    case the30173439047263138 = "30.173439047263138"
    case the30174737561598132 = "30.174737561598132"
    case the3017848460703381 = "30.17848460703381"
    case the30179560465036424 = "30.179560465036424"
}

enum Lng2: String, Codable {
    case empty = ""
    case the31593128442764282 = "31.593128442764282"
    case the3159319281578064 = "31.59319281578064"
    case the3159369707107544 = "31.59369707107544"
    case the31593704111874104 = "31.593704111874104"
    case the315992488401758 = "31.5992488401758"
    case the31603082366636954 = "31.603082366636954"
    case the3160321354866028 = "31.60321354866028"
    case the31605005264282227 = "31.605005264282227"
    case the31606500589408828 = "31.606500589408828"
    case the3162266289436165 = "31.62266289436165"
    case the31627278327941895 = "31.627278327941895"
    case the3163116135668296 = "31.63116135668296"
    case the31643285751342773 = "31.643285751342773"
    case the31644310355186462 = "31.644310355186462"
    case the3164663314819336 = "31.64663314819336"
    case the3164689064025879 = "31.64689064025879"
    case the31651811487972736 = "31.651811487972736"
}
