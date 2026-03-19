//
//  ContentView.swift
//  WidgetApp
//
//  Created by Chris Wahlberg on 19/03/2026.
//

import SwiftUI
import Combine




class ChangeColorTheme: ObservableObject {
    
    @Published var theme: Color = .teal //default color
}



struct ContentView: View {
    
    @StateObject private var changeColorTheme = ChangeColorTheme()
    
    var body: some View {
        
        
        ZStack{
            changeColorTheme.theme
                .ignoresSafeArea()
                
            
            HStack{
                
                VStack {
                    
                    Image(systemName: "paintbrush.pointed.fill")
                        .font(.system(size: 200))
                        .foregroundStyle(.black)
                    
              ColorPicker("press", selection: $changeColorTheme.theme)
                        .labelsHidden()
                    
                    Text("Press for color")
                        .font(.system(size: 20).bold())
                    
                  
                } // VSTAck
            } //HSTAck
        } // ZSsTack
        
      
    }
}

#Preview {
    ContentView()
}
