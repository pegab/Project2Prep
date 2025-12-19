//
//  ContentView.swift
//  Project2Prep
//
//  Created by Peter Gabriel on 19.12.25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var showingAlert = false
    
    
    func executeDelete() {
        print("Deleted")
    }
    
    var body: some View {
        HStack(spacing: 10){
            
            VStack{
                
                Color.blue
                    .frame(width: 40, height: 40)
           
            }
            
            VStack{
                Color.red
                    .frame(width: 40, height: 40)
            }
            
            VStack{
                Color.yellow
                    .frame(width: 40, height: 40)
            }
           
        }
        
        HStack(spacing: 15) {
            
            VStack{
                Color.blue
                    .frame(width: 40, height: 40)
           
            }
            
            VStack{
                Color.red
                    .frame(width: 40, height: 40)
               
            }
            
            VStack{
                Color.yellow
                    .frame(width: 40, height: 40)
            }
           
        }
        
        HStack(spacing: 20) {
            
            VStack{
                Color.blue
                    .frame(width: 40, height: 40)
           
            }
            
            VStack{
                Color.red
                    .frame(width: 40, height: 40)
            }
            
            VStack{
                
                Color.yellow
                    .frame(width: 40, height: 40)
                
                
                
            }
           
        }
        
        HStack(spacing: 20){
            
            Button {
                print("hello there")
            } label: {
                Label("Edit", systemImage: "pencil")
                    .padding()
                    .foregroundStyle(.white)
                    .background(.yellow)
                    .frame(width: 30, height: 30)
                    
            }
            
            
            //Button mit func anstelle von Trailing Closure
            Button("Delete selection", role: .destructive, action: executeDelete)
                //.padding()
                .background(.yellow)
            
            
            Color.secondary //reagiert auf Tag/Nacht Modus, lässt Background Color durchscheinen
                .frame(minWidth: 10,maxWidth: .infinity,maxHeight: 200)
            
            
            
            
        }
        .background(.blue)
        
        ZStack{
            Color(red:1, green: 0.8, blue: 0) // Man kann Farben auch selbst mischen
                .frame(minWidth: 20,maxWidth: .infinity,maxHeight: 200)
            Button("Show alert"){
                showingAlert = true
            }
                .buttonStyle(.bordered)
            //man muss den alert an den Button anbinden und einen Button zum Schließen des Alerts hinzufügen, der SchließButton muss
            //keinen Code ausführen, jeder Button Druck schließt einen Alert
                .alert("Important message", isPresented: $showingAlert) {
                    Button("Delete", role: .destructive) { }
                    Button("Cancel", role: .cancel) {}
                } message: {
                    Text("Please read this") //mit dieser second trailing closue kann man dem Alert einen Zusatz Text hinzufügen.
                }
            

        }
      
        ZStack(alignment: .top){
            VStack(spacing:0){
                LinearGradient(colors: [.blue, .red] , startPoint: .top, endPoint: .bottom)
            }
            
            Text("Hello")
                .foregroundStyle(.secondary)
                .padding(50)
                .background(.ultraThinMaterial)
        }
        
        ZStack{
            RadialGradient(colors: [.blue, .black], center: .center, startRadius: 20, endRadius: 200)
            //Custom made Button
            Button {
                print("Button was pressed")
            } label: {
                Text("Tap me!")
                    .padding()
                    .foregroundStyle(.white)
                    .background(.red)
            }
        }
        
        ZStack{
            AngularGradient(colors: [.red, .yellow,.green,.blue,.purple,.red], center: .center)
            Image(systemName: "pencil.circle")
                .foregroundStyle(.red)
                .font(.largeTitle)
        }
        
        ZStack{
            Text("Hello world")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .foregroundStyle(.white)
                .background(.indigo.gradient)
        }
        
        
    
        
    }
    
     
    
}

#Preview {
    ContentView()
}
