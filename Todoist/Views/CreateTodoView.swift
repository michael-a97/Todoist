//
//  CreateTodoView.swift
//  Todoist
//
//  Created by Michael Asnake on 05/09/2025.
//

import Foundation
import SwiftUI

struct CreateTodoView: View{
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) var dismiss
    @State private var name = ""
    @State private var note = ""
    @State private var priority: Priority = Priority.low
    
    var body : some View{
        NavigationStack{
            Form{
                TextField("Todo", text: $name)
                ZStack(alignment: .leading){
                    if note.isEmpty{
                        Text("Note(optional)")
                            .foregroundColor(Color(.systemGray3))
                    }
                    TextEditor(text: $note)
                        .frame(maxWidth:.infinity)
                        .lineLimit(2, reservesSpace: true)
                        .onChange(of: note){oldValue, newValue in
                            if newValue.count > 125 {
                                note = String(newValue.prefix(100))
                            }
                        }
                    
                }
                
                Picker("Priority",selection: $priority){
                    Text(Priority.low.desc).tag(Priority.low)
                    Text(Priority.medium.desc).tag(Priority.medium)
                    Text(Priority.high.desc).tag(Priority.high)
                }
                
                .frame(maxWidth: .infinity)
                .padding(.top, 8)
                .disabled( name.isEmpty)
            }
            .navigationTitle("Create Todo")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                Button("Save"){
                    let newTodo = Todo(
                        name: name,
                        note: (note.isEmpty ? nil : note),
                        priority: priority
                    )
                    context.insert(newTodo)
                    dismiss()
                }
            }
        
        }
        
    }
}

#Preview {
    CreateTodoView()
}
