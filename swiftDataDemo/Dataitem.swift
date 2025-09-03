//
//  Dataitem.swift
//  swiftDataDemo
//
//  Created by Dev Soni on 02/09/25.
//

import Foundation
import SwiftData

@Model // S2. Add @Model modifier for swiftdata to take it as model
class Dataitem: Identifiable{ // S1. Create a Data Model you to be saved.
    var id: String
    var creationDate: Date
    
    init() {
        id = UUID().uuidString
        creationDate = Date() // takes the current date and time
    }
}
