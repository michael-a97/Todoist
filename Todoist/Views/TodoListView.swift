//
//  ContentView.swift
//  Todoist
//
//  Created by Michael Asnake on 04/09/2025.
//

import SwiftUI
import SwiftData
struct TodoListView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Todo.createdAt, order: .reverse) private var todos: [Todo]
    @State var showCreateTodo = false
    
    var body: some View {
        VStack{
            if todos.isEmpty{
                ContentUnavailableView(
                    "You don't have any todos yet",
                    systemImage: "list.bullet.clipboard"
                ).frame(maxHeight:.infinity)
            }else{
                List{
                    ForEach(todos) { todo in
                        NavigationLink{
                            EditTodo(todo: todo)
                        }label:{
                            HStack{
                                VStack(alignment: .leading){
                                    Text(todo.name).foregroundStyle(.secondary)
                                    Text(todo.priority.desc)
                                }
                            }
                        }
                    }
                    .onDelete{ indexSet in
                        indexSet.forEach{index in
                            let todo = todos[index]
                            context.delete(todo)
                        }
                    }
                }
            }
            
        }
        .navigationTitle("Todos")
        .frame(maxHeight: .infinity)
        .toolbar{
            Button{
                showCreateTodo = true
            }label: {
                Image(systemName: "plus.circle.fill")
                    .imageScale(.large)
            }
        }
        .sheet(isPresented: $showCreateTodo){
            CreateTodoView()
                .presentationCornerRadius(16)
                .presentationDetents([.medium])
        }
        
    }
}

#Preview {
    TodoListView().modelContainer(for: Todo.self, inMemory: true)
}


extension Todo{
    var icon: Image {
        switch self.priority {
            case .low:
                Image(systemName: "gauge.with.dots.needle.33percent")

            case .medium:
                Image(systemName: "gauge.with.dots.needle.50percent")
            case .high:
                Image(systemName: "gauge.with.dots.needle.100percent")
        }
    }
}
