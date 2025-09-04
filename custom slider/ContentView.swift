//
//  ContentView.swift
//  custom slider
//
//  Created by Kehinde Bankole on 03/09/2025.
//

import SwiftUI

struct ContentView: View {
    @GestureState private var isActive = false
    @State private var value : CGFloat = 50
    @State private var prevValue : CGFloat = 50
    private var range : ClosedRange<CGFloat> = 0...100
    
    var body: some View {
        GeometryReader{
            
            let size = $0.size
            let width = (value / range.upperBound) * size.width
            
            ZStack{
                Rectangle()
                    .fill(Color.black.opacity(0.4))
                Rectangle()
                    .fill(Color.red)
                    .mask(alignment: .leading) {
                        Rectangle()
                            .frame(width: width)
                    }
            }
            .gesture(
                DragGesture(minimumDistance: 0)
                    .updating($isActive) { _, out, _ in
                        out = true
                    }
                    .onChanged { value in
                        let progress = ((value.translation.width / size.width) *  range.upperBound) + prevValue
                        self.value = max(min(progress,  range.upperBound), range.lowerBound)
                    }.onEnded { _ in
                        prevValue = value
                    }
            )
            .frame(height: 50)
            .clipShape(      RoundedRectangle(cornerRadius: 15))
         
            .animation(.snappy, value: isActive).padding()
        }
    }
}

#Preview {
    ContentView()
}
