//
//  ContentView.swift
//  StopWatch
//
//  Created by Michael Feely on 09/02/2026.
//

import SwiftUI

struct TimerView: View {
    @ObservedObject var viewModel: StopWatchViewModel
    @Namespace private var namespace
    
    var body: some View {
        VStack {
            Spacer()
                .frame(maxHeight: 30)
            
            Text(viewModel.time)
                .font(.largeTitle)
                .fontWeight(.semibold)
            
            HStack{
                
                Button(action: {
                    withAnimation(.spring()) {
                        viewModel.isRunning ? viewModel.stop() : viewModel.start()
                    }
                }) {
                    Text(viewModel.isRunning ? "Stop" : "Start")
                        .font(.headline)
                        .withDefaultButtonStyle(
                            backgroundColor: viewModel.isRunning ? .yellow : .green
                        )
                }
                .withPressableStyle(scaledAmount: 0.9)
                .matchedGeometryEffect(id: "startStop", in: namespace)

                
                                
                Spacer()
                
                Button(action: {
                    viewModel.reset()
                }, label: {
                    Text("Reset")
                        .font(.headline)
                        .withDefaultButtonStyle(backgroundColor: Color.red)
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




