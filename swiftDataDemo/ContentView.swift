//
//  ContentView.swift
//  swiftDataDemo
//
//  Created by Dev Soni on 02/09/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext) private var context // S5. Create a ref to the context entity. Only Referencing because when we create the container in S4 it auto make the context. creating here cause all the CRUD operations will be performed here.
    // the model context acts as an interface between us and the underlying database. We perform the data operations on the database by using the model context.
    
    @Query private var items: [Dataitem] // S7. Creating var to store the dataitems. SwiftData populates all the dataitems here
    // @Query modifier keep everything up to data. so as soon as you add an item it automatically unpdtew the list
    
    var body: some View {
        VStack {
            List(items) { item in
                HStack{
                    Text(item.creationDate.description) // S8. Display the dataitems
                    Spacer()
                    Button("Update") {
                        item.creationDate = Date() // S9. Updates the creation date to the latest datetime
                    }
                }
                .swipeActions { // using the swipe action
                    Button("Delete") {
                        context.delete(item) // S10: Delete the dataitem
                    }
                }
            }
            Button("Add") { // S6. Button to perfrom C operation
                //  create a new data item
                let data = Dataitem()
                
                // add it to the database
                context.insert(data)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
