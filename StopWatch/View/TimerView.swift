//
//  ContentView.swift
//  StopWatch
//
//  Created by Michael Feely on 09/02/2026.
//

import SwiftUI

struct TimerView: View {
    @ObservedObject var viewModel: ContentViewModel
    
    var body: some View {
        VStack {
            Spacer()
                .frame(maxHeight: 30)
            
            Text(viewModel.time)
                .font(.largeTitle)
                .fontWeight(.semibold)
            
            HStack{
                Button(viewModel.isRunning ? "Pause" : "Start") {
                    viewModel.isRunning ? viewModel.stop() : viewModel.start()
                }
                .padding()
                .frame(maxWidth: .infinity)
                .padding()
                .background(viewModel.isRunning ? Color.yellow : Color.green)
                .cornerRadius(10)
                
                Spacer()
                
                Button(action: {
                    
                }, label: {
                    Text("Reset")
                        .font(.headline)
                        .withDefaultButtonStyle()
                })
                .withPressableStyle(scaledAmount: 0.9)


            }
                        
            Spacer()
            
        }
        .onAppear() {
            viewModel.restore()
        }
        .padding()
    }
}




