import SwiftUI


struct JoyPageView: View {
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
                                red: 251/255,
                                green: 245/255,
                                blue: 203/255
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

                    Text("It seems like you’re feeling happy")
                        .font(.title2.bold())
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)

                    VStack{Image(.joy1)
                            .resizable()
                            .scaledToFit()
                        .frame(width: 350, height: 350)}
                    .padding(.top,-76)

                    HStack {
                        Text("Let’s enjoy this feeling together")
                            .font(.system(size: 19, weight: .medium))
                            .foregroundColor(Color(
                                red: 95/255,
                                green: 95/255,
                                blue: 95/255
                            ))
                            .padding(.top,17,)
                            .padding(.leading,-90)
                    }
                    .padding(.bottom, 30)

                    VStack(spacing: 40) {
                        Button {
                            activeSheet = .breathe
                        } label: {
                            Text("Enjoy this moment")
                                .font(.subheadline.weight(.bold))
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
                                    .presentationDetents([.large])
            }
            // 👇 شيت التنفس
            .sheet(item: $activeSheet) { _ in
                BreatheSheetViewJoy()
                    .presentationDetents([.large])
                    .presentationDragIndicator(.visible)
            }
           
        }  .toolbar(.hidden,for: .tabBar)
     
    }
}




#Preview {
   JoyPageView().environmentObject(MoodStore())
}
