//
//  User.swift
//  DataApp
//
//  Created by Abhiram Kancharla on 12/26/24.
//

import Foundation

struct User: Codable {
    let id: String
    let name: String
    let email: String
    let joined: TimeInterval
}
