//
//  Todo.swift
//  Todoist
//
//  Created by Michael Asnake on 04/09/2025.
//

import Foundation
import SwiftData

@Model
class Todo{
    var name: String
    var note: String?
    var createdAt: Date
    var completedAt: Date?
    var priority: Priority
    var status: Status

    
    init(
        name: String,
        note: String?,
        createdAt: Date = Date.now,
        completedAt: Date? = nil,
        priority: Priority = Priority.low,
        status: Status = Status.todo,
    ) {
        self.name = name
        self.note = note
        self.createdAt = createdAt
        self.completedAt = completedAt
        self.priority = priority
        self.status = status
    }
}

enum Priority : Int, Codable, Identifiable,CaseIterable{
    case low, medium, high
    var id:Self{
        self
    }
    var desc:String{
        switch self {
        case .low:
            "Low"
        case .medium:
            "Medium"
        case .high:
            "High"
        }
    }
    
}

enum Status: Int, Codable,Identifiable, CaseIterable{
    case todo, inProgress, completed
    
    var id:Self{
        self
    }
    
    var desc:String{
        switch self {
        case .todo:
            "Todo"
        case .inProgress:
            "In progres"
        case .completed:
            "Completed"
        }
    }
}
