//
//  AngerPage.swift
//  Feelingapp
//
//  Created by Norah on 05/07/1447 AH.
//

import SwiftUI

// MARK: - Colors
extension Color {
    static let appBG = Color(red: 246/255, green: 244/255, blue: 241/255)
    static let angerPink = Color(red: 242/255, green: 170/255, blue: 170/255)
    static let softCard = Color.white.opacity(0.92)
    static let softButton = Color.white.opacity(0.90)
    static let softStroke = Color.black.opacity(0.08)
    static let darkText = Color(red: 95/255, green: 95/255, blue: 95/255)
}

// MARK: - Anger Page
struct AngerPageView: View {
    
    @State private var activeSheet: ActivePage? = nil
    @State private var showCameraSheet = false
    
    enum ActivePage: Identifiable {
        case breathe, tips, shake
        var id: Int { hashValue }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBG.ignoresSafeArea()
              
                VStack {
                    Spacer()
                    GeometryReader { geo in
                        Rectangle()
                            .fill(Color.angerPink.opacity(0.65))
                            .frame(height: geo.size.height * 0.58)
                            .clipShape(
                                UnevenRoundedRectangle(
                                    topLeadingRadius: 120,
                                    bottomLeadingRadius: 0,
                                    bottomTrailingRadius: 0,
                                    topTrailingRadius: 120
                                )
                            )
                            .frame(maxHeight: .infinity, alignment: .bottom)
                    }
                    .ignoresSafeArea()
                }
                .ignoresSafeArea()
                
                
                VStack(spacing: 0) {
                    Spacer().frame(height: 15)
                    
                    Text("It seems like you’re feeling angry")
                        .font(.title2.bold())
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    
                    Image(.anger1)
                        .resizable()
                    .scaledToFit()
                        .frame(width: 300, height: 300)
                   .offset(y:-45)
                    
                    HStack {
                        Text("Let’s take care of it together")
                            .font(.system(size: 19, weight: .medium))
                            .foregroundColor(.darkText)
                            .padding(.leading,-115)
                        
                   }
                    .padding(.bottom, 22)
                    
                    VStack(spacing: 40) {
                        
                        Button {
                            activeSheet = .breathe
                        } label: {
                            //Image(systemName: "wind")
                            Text("Breathe with me")
                                .font(.subheadline.weight(.semibold))
                        }
                        .foregroundColor(.darkText)
                        .frame(width:160, height: 42)
                        .background(Color.white.opacity(0.92))
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                        .shadow(color: Color.black.opacity(0.10), radius: 1, x: 0, y: 4)

                            
                            
                            Button {
                                activeSheet = .tips
                            } label: {
                                HStack(spacing: 8) {
                                    
                                    Text("Calming tips")
                                        .font(.subheadline.weight(.semibold))
                                }
                                .foregroundColor(.darkText)
                                .frame(width: 160, height: 42)
                                .background(Color.white.opacity(0.92))
                                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                                .shadow(color: Color.black.opacity(0.10), radius: 1, x: 0, y: 4)
                            }
                            
                            Button {
                                activeSheet = .shake
                            } label: {
                                HStack(spacing: 8) {
                                    
                                    Text("Shake it off")
                                        .font(.subheadline.weight(.semibold))
                                }
                                .foregroundColor(.darkText)
                                .frame(width: 160, height: 42)
                                .background(Color.white.opacity(0.92))
                                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                                .shadow(color: Color.black.opacity(0.10), radius: 1, x: 0, y: 4)
                            }
                            
                        }
                        
                        Spacer()
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button { showCameraSheet = true } label: {
                            Image(systemName: "camera.shutter.button")
                                .foregroundStyle(Color.darkText)
                        }
                    }
                    
                }
                .sheet(isPresented: $showCameraSheet) {
                    CaptureTheMomentSheet(date: Date())
                                        .presentationDetents([.large])
                }
                .sheet(item: $activeSheet) { item in
                    switch item {
                    case .breathe:
                        AngerBreatheFullSheet()
                            .presentationDetents([.large])
                            .presentationDragIndicator(.visible)
                        
                    case .tips:
                        AngerTipsFullSheet()
                            .presentationDetents([.large])
                            .presentationDragIndicator(.visible)
                        
                    case .shake:
                        AngerShakeFullSheet()
                            .presentationDetents([.large])
                            .presentationDragIndicator(.visible)
                    }
                }
               
            } .toolbar(.hidden, for: .tabBar)
        }
    }
    
    
    
 
    
 

    // MARK: -

    #Preview{
        AngerPageView() .environmentObject(MoodStore())
    }
