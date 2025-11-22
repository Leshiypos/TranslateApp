//
//  WordItem.swift
//  TranslateApp
//
//  Created by Валентин on 19.11.25.
//

import Foundation
import RealmSwift

class WordItem: Object, Identifiable{
    @Persisted(primaryKey: true) var id: ObjectId
    @Persisted var location: String = "TR"
    @Persisted var mainWord: String = ""
    @Persisted var wordTranslate: String = ""
    @Persisted var wordDescrition: String = ""
    @Persisted var weight: Int = 0
    
    override class func primaryKey() -> String? {
        return "id"
    }
}
