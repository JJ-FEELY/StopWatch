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
                Button("Start") {
                    viewModel.startTimer()
                }
                .padding()
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.green)
                .cornerRadius(10)
                
                Spacer()
                
                if viewModel.isRunning{
                    Button("Stop") {
                        viewModel.stop()
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(10)
                } else if !viewModel.isRunning{
                    Button("Reset") {
                        viewModel.reset()
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(10)

                }
                
                

            }
                        
            Spacer()
            
        }
        .onAppear() {
            viewModel.restore()
        }
        .padding()
    }
}

