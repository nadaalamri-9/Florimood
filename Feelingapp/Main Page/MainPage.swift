//
//  ContentView.swift
//  FloryMood
//
//  Created by Nada ALamri on 05/07/1447 AH.
//
import SwiftUI

struct MainPage: View {
    @State private var showSheet = false
    @StateObject private var streakManager = StreakManager()
    @EnvironmentObject var moodStore: MoodStore
    
    var body: some View {
        NavigationStack {
            ZStack {
                // خلفية الشاشة
                Color(
                    red: 246/255,
                    green: 244/255,
                    blue: 241/255
                )
                .ignoresSafeArea()
                
                    // الستريك
                    VStack {
                        Button {
                            showSheet = true //الحاله ترو
                        } label: {
                            Image(.streak)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 24, height: 26)
                        }
                        
                        Text("\(streakManager.streak) days!")
                            .font(.system(size: 14))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, -250)
                    .padding(.horizontal,16)
                    .padding(.leading)
                    
                    // العنوان
                    VStack{
                        VStack {
                            Text("Hello!")
                                .bold()
                                .font(.title)
                            
                            Text("How are you feeling today?")
                                .font(.body)
                        }
                        .padding(.top, -80)
                        
                        // الكارد
                        VStack(spacing: 190) {
                            
                            // الصف الأول الغضب والفرح
                            HStack(spacing: 30) {
                                emotionCard(
                                    image: Image(.anger1),
                                    title: "Anger is when you feel irritated, frustrated,or upset.",
                                    spacing: -211,
                                    destination: AngerPageView(),ImageSize: CGSize(width: 122, height: 114)
                                )
                                .simultaneousGesture(TapGesture().onEnded {
                                    moodStore.setMood(.anger, for: Date())
                                })
                                
                                emotionCard(
                                    image: Image(.joy1),
                                    title: "Joy is when you feel light, positive, or happy.",
                                    spacing: -214,
                                    destination: JoyPageView(),ImageSize: CGSize(width: 130, height: 122)
                                )
                                .simultaneousGesture(TapGesture().onEnded {
                                    moodStore.setMood(.joy, for: Date())
                                })
                            }
                            
                            // الصف الثاني الخوف والحزن
                            HStack(spacing: 45) {
                                emotionCard(
                                    image: Image(.fear1),
                                    title: "Fear is when you feel anxious, worried, or unsafe.",
                                    spacing: -193,
                                    destination: FearPageView(),ImageSize: CGSize(width: 110, height: 102)
                                )
                                .simultaneousGesture(TapGesture().onEnded {
                                    moodStore.setMood(.fear, for: Date())
                                })
                              
                                
                                emotionCard(
                                    image: Image(.sadness1),
                                    title: "Sadness is when you feel low, tired, or heavy inside.",
                                    spacing: -187,
                                    destination: SadPageView(),
                                    ImageSize: CGSize(width: 110, height: 102)
                                )
                          
                                .simultaneousGesture(TapGesture().onEnded {
                                    moodStore.setMood(.sadness, for: Date())
                                })
                            }
                        }.padding(.top, 70)
                    }.padding(.top,150)
                }.padding(.top, -200)
            
            }.onAppear {
                streakManager.updateStreakIfNeeded()
            }
        
            .sheet(isPresented: $showSheet) {
                StreakSheetView(streakManager: streakManager)
                    .presentationDetents([.medium])
            }
        }
    }
        


#Preview {
    MainPage()
}

