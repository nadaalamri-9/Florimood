//
//  BreathingOfFear.swift
//  Feelingapp
//
//  Created by Norah on 05/07/1447 AH.
//

import SwiftUI
import Combine

// واجهة التنفس
struct BreatheSheetViewFear2: View {
    @Environment(\.dismiss) var dismiss
    @State private var completion: CGFloat = 0.0
    @State private var isInhaling = true
    @State private var countdown = 7
    @State private var isActive = false
    let timer = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()
    let secondTimer = Timer.publish(every: 1.0, on: .main, in: .common).autoconnect()
    
    var body: some View {
        NavigationStack{
            VStack(spacing: 30) {
            
    
                Text("Let’s slow this down")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Spacer()
                ZStack {
                    Circle()
                        .stroke(Color.gray.opacity(0.1), lineWidth: 10)
                        .frame(width: 200, height: 200)
                    
                    Circle()
                        .trim(from: 0, to: completion)
                        .stroke(Color.gray.opacity(0.6), style: StrokeStyle(lineWidth: 12, lineCap: .round))
                        .frame(width: 200, height: 200)
                        .rotationEffect(.degrees(-90))
                    
                    Image("bee")
                        .resizable()
                        .frame(width: 35, height: 35)
                        .offset(y: -100)
                        .rotationEffect(.degrees(Double(completion * 360)))
                    if !isActive {
                        Button(action: {
                            withAnimation { isActive = true }
                        }) {
                            Text("Start")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundColor(.black)
                                .frame(width: 100, height: 100)
                                .background(Color.gray.opacity(0.1))
                                .clipShape(Circle())
                        }
                    } else {
                        VStack(spacing: 0) {
                            Text("\(countdown)")
                                .font(.system(size: 55, weight: .bold, design: .rounded))
                                .offset(y: -5)
                            
                            Text(isInhaling ? "Inhale" : "Exhale")
                                .font(.system(size: 22, weight: .medium))
                        }
                        .foregroundColor(.black)
                        .transition(.scale.combined(with: .opacity))
                    }
                }
                
                Spacer()
                
                VStack(spacing: 30) {
                    Text("Place your hand on your heart")
                        .fontWeight(.semibold)
                    Text("It's okay to feel this way")
                        .font(.footnote)
                        .foregroundColor(.gray)
                    
                    Button(action: { dismiss() }) {
                        Text("I feel better")
                            .font(.headline)
                            .foregroundColor(.gray)
                            .frame(width: 140, height: 44)
                            .background(Color.white)
                            .cornerRadius(16)
                            .shadow(color: Color.black.opacity(0.15), radius: 10, x: 0, y: 6)
                    }
                    .padding(.top, 30)
                }
                .padding(.bottom, 150)
            }
            .onReceive(timer) { _ in
                guard isActive else { return }
                withAnimation(.linear(duration: 0.1)) {
                    if isInhaling {
                        completion += 0.02
                        if completion >= 1.0 {
                            isInhaling = false
                            countdown = 7
                        }
                    } else {
                        completion -= 0.02
                        if completion <= 0.0 {
                            isInhaling = true
                            countdown = 7
                        }
                    }
                }
            }
            .onReceive(secondTimer) { _ in
                guard isActive else { return }
                if countdown > 1 {
                    countdown -= 1
                } else {
                    countdown = 7
                }
            }   .navigationTitle("Breathe with me")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 16, weight: .bold))
                        }
                    }
                }
        }
        
    }
}
#Preview {
    BreatheSheetViewFear2()
}



