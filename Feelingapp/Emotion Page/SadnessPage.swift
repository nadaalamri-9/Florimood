//
//  SadnessPage.swift
//  Feelingapp
//
//  Created by Norah on 05/07/1447 AH.
//
import SwiftUI


struct SadPageView: View {
    @State private var activeSheet: ActivePage? = nil
    @State private var showCameraSheet = false

    enum ActivePage: Identifiable {
        case breathe, rule, questions
        var id: Int { hashValue }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 246/255, green: 244/255, blue: 241/255)
                    .ignoresSafeArea()

                VStack {
                    Spacer()
                    GeometryReader { geo in
                        Rectangle()
                            .fill(Color(
                                red: 229/255,
                                green: 235/255,
                                blue: 238/255
                            ))
                            .frame(height: geo.size.height * 0.58)
                            .cornerRadius(120, corners: [.topLeft, .topRight])
                            .frame(maxHeight: .infinity, alignment: .bottom)
                    }
                    .ignoresSafeArea()
                }
                .ignoresSafeArea()

                VStack(spacing: 0) {
                    Spacer().frame(height: 19)

                    Text("It seems like you’re feeling sad")
                        .font(.title2.bold())
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)

                    Image(.sadness1)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 280, height: 280)

                    HStack {
                        Text("Let’s take care of it together")
                            .font(.system(size: 19, weight: .medium))
                            .foregroundColor(Color(
                                red: 95/255,
                                green: 95/255,
                                blue: 95/255
                            ))
                            .padding(.top,17,)
                            .padding(.leading,-115)
                    }
                    .padding(.bottom, 30)

                    VStack(spacing: 40) {
                        Button {
                            activeSheet = .breathe
                        } label: {
                            Text("Breathe with me")
                                .font(.headline.bold())
                                .foregroundColor(Color(
                                    red: 95/255,
                                    green: 95/255,
                                    blue: 95/255
                                ))
                                .font(.subheadline.weight(.semibold))
                                .foregroundColor(Color.gray)
                                .frame(width: 160, height: 42)
                                .background(Color.white.opacity(0.85))
                                .cornerRadius(14)
                                .shadow(color: Color.black.opacity(0.10),
                                        radius: 10, x: 0, y: 6)
                        }
                        
                    }
                    VStack(spacing: 40) {
                        Button {
                            activeSheet = .questions
                        } label: {
                            Text("Gentle Questions")
                                .font(.headline.bold())
                                .foregroundColor(Color(
                                    red: 95/255,
                                    green: 95/255,
                                    blue: 95/255
                                ))
                                .font(.subheadline.weight(.semibold))
                                .foregroundColor(Color.gray)
                                .frame(width: 160, height: 42)
                                .background(Color.white.opacity(0.85))
                                .cornerRadius(14)
                                .shadow(color: Color.black.opacity(0.10),
                                        radius: 10, x: 0, y: 6)
                        }
                        .padding(.top, 50)
                    }

                    Spacer()
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showCameraSheet = true
                    } label: {
                        Image(systemName: "camera.shutter.button")
                            .foregroundStyle(Color(
                                red: 95/255,
                                green: 95/255,
                                blue: 95/255
                            ))
                    }
                }
            }
            .sheet(isPresented: $showCameraSheet) {
                CaptureTheMomentSheet(date: Date())
                                    .presentationDetents([.large])            }
            // 👇 شيت التنفس
            .sheet(item: $activeSheet) { page in
                switch page {
                case .breathe:
                    BreatheSheetViewFear2()
                        .presentationDetents([.large])
                        .presentationDragIndicator(.visible)

                case .questions:
                    GentleQuestionsSheetView()
                        .presentationDetents([.large])
                        .presentationDragIndicator(.visible)

                case .rule:
                    Text("Rule Page")
                }
            }
           
        } .toolbar(.hidden, for: .tabBar)
    }
}


#Preview {
    SadPageView() .environmentObject(MoodStore())
}
