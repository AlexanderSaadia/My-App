//
//  ContentView.swift
//  My App
//
//  Created by Alexander Saadia on 27/02/26.
//

import SwiftUI

struct ContentView: View {
    @State private var selection = 1
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    ZStack {
                        Circle()
                    }
                    .containerRelativeFrame(.horizontal, count: 5, span: 1, spacing: 0)
                    
                    Text ("Alexander Saadia")
                    
                    Spacer()
                }
                
                VStack {
                    Rectangle()
                        .fill(Color.blue)
                        .overlay {
                            VStack {
                                HStack {
                                    Text ("Activities Complited")
                                    
                                    Spacer()
                                    
                                    Text ("View Stats")
                                }
                            }
                        
                            Spacer()
                            
                            Circle()
                                .aspectRatio(2.0/1.0, contentMode: .fit)
                            
                        }
                }
                .containerRelativeFrame(.vertical, count: 7, span: 2, spacing: 0)
                
                Spacer()
                    .containerRelativeFrame(.vertical, count: 30, span: 1, spacing: 0)
                
                Text ("Todays Activities")
                
                Rectangle()
                    .fill(Color.pink)
                    .overlay {
                        List {
                            VStack {
                                ActivitiesView(activity: "Running", checkmark: true)
                                ActivitiesView(activity: "Basketball", checkmark: true)
                                ActivitiesView(activity: "Meditating ", checkmark: true)
                                
                                Spacer()
                            }
                        }
                        .listStyle(.plain)
                    }
                
                Spacer()
                    .containerRelativeFrame(.vertical, count: 30, span: 1, spacing: 0)
                
                Text ("Goals")
                
                Rectangle()
                    .fill(.yellow)
                    .overlay {
                        VStack{

                            Picker ("Current Selection", selection: $selection) {
                                Text ("Daily") .tag("Daily")
                                Text ("Weekly") .tag("Weekly")
                                Text ("Monthly") .tag("Monthly")
                                Text ("Yearly") .tag("Yearly")
                            }
                            .pickerStyle(.segmented)

                            Spacer()
                            
                            HStack {
                                Text ("Goals...")
                                Spacer()
                            }
                            
                            Spacer()
                        }
                    
                    }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

struct ActivitiesView: View {
    
    let activity: String
    let checkmark: Bool
    
    var body: some View {
        HStack {
          Text (activity)
            
            Spacer()
            
            VStack(alignment: .trailing){
                Text("\(Image(systemName: checkmark ? "checkmark.circle.fill" : "checkmark.circle  "))")
                    .foregroundStyle(.green)
            }
        }
    }
}
