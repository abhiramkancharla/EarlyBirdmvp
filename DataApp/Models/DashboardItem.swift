//
//  DashboardItem.swift
//  DataApp
//
//  Created by Abhiram Kancharla on 12/26/24.
//

import Foundation

struct DashboardItem: Codable, Identifiable {
    let id: String
    let title: String
    let dueDate: TimeInterval
    let createdDate: TimeInterval
    var isDone: Bool
    
    mutating func setDone(_ state: Bool) {
        isDone = state
    }
}
