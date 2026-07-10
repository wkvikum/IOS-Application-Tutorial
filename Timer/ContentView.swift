//
//  ContentView.swift
//  Timer
//
//  Created by W.K.W.D.M on 2026-06-09.
//

import SwiftUI




struct ContentView: View {
    // variables
       @State private var timeCount: TimeInterval = 0.0
       @State    private var timer: Timer? = nil
       @State    private var running = false
       @State    private var laps: [TimeInterval] = []
    
    
    var body: some View {
        VStack (spacing: 20){
            Spacer()
            
            Text("Time Counter")// heade title
                .font(.system(size: 30,weight: .bold ,design: .rounded))
            Spacer()
            
            // time dispaly
            Text(timemachine(timeCount))
                .font(.system(size: 40,weight: .thin ,design: .rounded))
            Spacer()
            
    // buttons
            HStack (spacing:30){
                
                // start button
                Button(action: {
                    if(running){
                        Stop()
                    }else{
                        Start()
                    }
                    
                }, label: {
                    Text(running ? "Stop" : "Start")
                        .font(.system(size: 18))
                        .foregroundColor(running ? .red: .blue)
                        .frame(width: 100, height:40 )
                        .background(running ? Color.red.opacity(0.1): Color.blue.opacity(0.1))
//                        .clipShape(Rectangle())
                        .cornerRadius(16)
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(running ? Color.red: .blue, lineWidth: 1))
                         
                    
                })
                
                
                // rese/split button
                Button(action: {
                    if(running){
                        Spilt()
                    }else{
                        Reset()
                    }
                    
                }, label: {
                    Text(running ? "Split":"Reset")
                        .font(.system(size: 18))
                        .foregroundColor(running ? .green: .blue)
                        .frame(width: 100, height:40 )
                        .background(running ? Color.green.opacity(0.1): Color.blue.opacity(0.1))
//                        .clipShape(Rectangle())
                        .cornerRadius(16)
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(running ? Color.green: .blue, lineWidth: 1))
                })
                
                
            }.padding(.horizontal, 20)
            
          
    // Time splits display
            
            List{
                
                ForEach(laps.indices.reversed(), id: \.self){
                    
                    index in HStack(spacing:50){
                        Text("Lap \(index + 1)")
                        
                        Spacer()
                        
                        Text(timemachine(laps[index]))
                        
                    }
                    
                }
            }
            .listStyle(PlainListStyle())
            .frame(maxHeight: 300)
            
            
            
            Text("Welcome to IOS")
            Text("NIBM")
        }
        .padding()
    }
    
    // All Functions
    
    func Start() {
        running = true
        timer = Timer.scheduledTimer(withTimeInterval: 0.01, repeats: true) { _ in
                    timeCount += 0.01
                }
        
    }
    
    func Stop() {
        running = false
        timer?.invalidate()
        timer = nil
    }
    
    func Spilt() {
        laps.append(timeCount)
    }
    
    func Reset() {
        timeCount = 0.0
        laps.removeAll()
    }
    
    func timemachine(_ time: TimeInterval) -> String {
            let minutes = Int(time) / 60
            let seconds = Int(time) % 60
            let milliseconds = Int((time.truncatingRemainder(dividingBy: 1)) * 100)
            
            return String(format: "%02d.%02d.%02d", minutes, seconds, milliseconds)
        }
    
    
//    func timeMachine(_time: TimeInterval) -> String {
//    let minutes = Int(time) / 60
//    let seconds = Int(time) % 60
//    }
}

#Preview {
    ContentView()
}
