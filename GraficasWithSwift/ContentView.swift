//
//  ContentView.swift
//  GraficasWithSwift
//
//  Created by WIN603 on 03/10/25.
//


import SwiftUI

struct ContentView: View {
    
    var body: some View {
        ScrollView(.vertical){
            VStack(){
                DonaView()
                BarView()
                AreaMarkView()
            }
        }.padding(30)
        
        
    }
}

#Preview {
    ContentView()
}
