import SwiftUI
import Combine

struct FearPageView: View {
    @State private var activeSheet: ActivePage? = nil
    @State private var showCameraSheet = false
    
    
    enum ActivePage: Identifiable {
        case breathe, rule, questions
        var id: Int { hashValue }
    }
    
    var body: some View {
        NavigationStack{
            ZStack {
                Color(red: 246/255, green: 244/255, blue: 241/255).ignoresSafeArea()
                
                VStack {
                    Spacer()
                    GeometryReader { geo in
                        Rectangle()
                            .fill(Color(
                                red: 240/255,
                                    green: 243/255,
                                    blue: 225/255
                            ))
                            .frame(height: geo.size.height * 0.58)
                            .cornerRadius(120, corners: [.topLeft, .topRight])
                            .frame(maxHeight: .infinity, alignment: .bottom)
                    }
                    .ignoresSafeArea()
                    
                }
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    
                    
                    
                    Spacer().frame(height: 40)
                    Text("It seems like you're feeling afraid")
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                        .multilineTextAlignment(.center).padding(.horizontal, 40)
                    
                    Image(.fear1).resizable().scaledToFit().frame(width: 280, height: 280).padding(.vertical, -13)
                    
                    HStack {
                        Text("Let's take care of it together")
                            .font(.system(size: 19, weight: .medium))
                            .foregroundColor(.gray.opacity(1)).padding(.leading, 30)
                        Spacer()
                    }.padding(.bottom, 30)
                    
                    VStack(spacing: 40) {
                        Button(action: { activeSheet = .breathe }) {
                            Text("Breathe with me")
                                .font(.headline)
                                .foregroundColor(.gray)
                                .frame(width: 140, height: 44)
                                .background(Color.white)
                                .cornerRadius(16)
                                .shadow(color: Color.black.opacity(0.15), radius: 10, x: 0, y: 6)
                        }
                        
                        Button(action: { activeSheet = .rule }) {
                            Text("“5,4,3,2,1” Rule")
                                .font(.headline)
                                .foregroundColor(.gray)
                                .frame(width: 140, height: 44)
                                .background(Color.white)
                                .cornerRadius(16)
                                .shadow(color: Color.black.opacity(0.15), radius: 10, x: 0, y: 6)
                        }
                        
                        Button(action: { activeSheet = .questions }) {
                            Text("Gentle questions")
                                .font(.headline)
                                .foregroundColor(.gray)
                                .frame(width: 140, height: 44)
                                .background(Color.white)
                                .cornerRadius(16)
                            .shadow(color: Color.black.opacity(0.15), radius: 10, x: 0, y: 6)                    }
                    }
                    .padding(.horizontal, 30)
                    Spacer()
                }
            }   .toolbar {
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
                                    .presentationDetents([.large])
            }
            
            
            .sheet(item: $activeSheet) { item in
                switch item {
                case .breathe:
                    BreatheSheetViewFear()
                        .presentationDetents([.large])
                        .presentationDragIndicator(.visible)
                case .rule:
                    Rule54321SheetView()
                        .presentationDetents([.large])
                        .presentationDragIndicator(.visible)
                case .questions:
                    GentleQuestionsSheetView()
                        .presentationDetents([.large])
                        .presentationDragIndicator(.visible)
                }
                
            }
        }.toolbar(.hidden, for: .tabBar)
    }
}
                 
#Preview {
   FearPageView() .environmentObject(MoodStore())
}
