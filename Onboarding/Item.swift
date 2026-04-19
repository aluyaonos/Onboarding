//
//  Item.swift
//  Onboarding
//
//  Created by Onoriode Aluya on 19/04/2026.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
