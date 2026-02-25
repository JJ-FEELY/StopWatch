//
//  CusomButton.swift
//  StopWatch
//
//  Created by Michael Feely on 12/02/2026.
//
import SwiftUI

extension View{
    func withPressableStyle(scaledAmount: CGFloat = 0.9) -> some View{
        buttonStyle(PressableButtonStyle(scaledAmount: scaledAmount))
    }
}

struct PressableButtonStyle: ButtonStyle {
    let scaledAmount: CGFloat
    
    init(scaledAmount: CGFloat) {
        self.scaledAmount = scaledAmount
    }
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? scaledAmount : 1.0)
            .opacity(configuration.isPressed ? 0.3 : 1.0)
    }
    
    
}

struct DefaultButtonViewModifier: ViewModifier {
    let backgroundColor : Color
    
    func body(content: Content) -> some View {
        content
            .foregroundStyle(.white)
            .frame(height: 55)
            .frame(maxWidth: .infinity)
            .background(backgroundColor)
            .cornerRadius(10)
            .shadow(radius: 10)
            
    }
}
extension View{
    func withDefaultButtonStyle(backgroundColor: Color = .blue) -> some View {
        modifier(DefaultButtonViewModifier(backgroundColor: backgroundColor))
    }
}
