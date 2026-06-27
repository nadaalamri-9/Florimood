// واجهة 5-4-3-2-1

import SwiftUI
struct Rule54321SheetView: View {
    @Environment(\.dismiss) var dismiss
    @State private var step = 0
    @State private var texting = ""
    let stepsText = [
        "Write 5 things you can see around you",
        "Touch 4 things around you",
        "Hear 3 things around you",
        "Smell 2 things around you",
        "Taste 1 thing around you"
    ]
    
    var body: some View {
        NavigationStack{
            
               
                VStack(spacing: 0) {
                 
                    
                    Spacer()
                    
                    Group {
                        if step == 0 {
                            ZStack {
                                Image(.group261).resizable().frame(width: 120, height: 120).offset(y: -95)
                                Image(.group265).resizable().frame(width: 120, height: 120).offset(x: 98, y: -5)
                                Image(.group264).resizable().frame(width: 120, height: 120).offset(x: 60, y: 120)
                                Image(.group263).resizable().frame(width: 120, height: 120).offset(x: -60, y: 120)
                                Image(.group262).resizable().frame(width: 120, height: 120).offset(x: -98, y: -5)
                                Image(.hand1).resizable().frame(width: 80, height: 80).offset(x: 59, y: -70)
                                Image(.hand2).resizable().frame(width: 80, height: 90).offset(x: 99, y: 50).rotationEffect(.degrees(125))
                                Image(.hand3).resizable().frame(width: 70, height: 70).offset(x: 8, y: 95).rotationEffect(.degrees(150))
                                Image(.hand4).resizable().frame(width: 70, height: 70).offset(x: -40, y: 105).rotationEffect(.degrees(-80))
                                Image(.hand5).resizable().frame(width: 65, height: 65).offset(x: -100, y: 90).rotationEffect(.degrees(-49))
                            }
                            .frame(height: 350)
                        } else {
                            VStack(spacing: 20) {
                                Spacer()
                                
                                Text(stepsText[step - 1])
                                    .font(.title3)
                                    .fontWeight(.medium)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal)
                                
                                Color.clear.frame(height: 25)
                                if step == 1 {
                                    ZStack(alignment: .topLeading) {
                                        RoundedRectangle(cornerRadius: 15)
                                            .stroke(Color.gray.opacity(0.2))
                                            .frame(height: 100)
                                        TextField("You can answer here...", text: $texting)
                                            .padding(15)
                                    }
                                    .padding(.horizontal, 40)
                                    .padding(.bottom, 15)
                                }
                                
                                Text("“Or you can say them out loud”")
                                    .italic()
                                    .foregroundColor(.gray)
                                    .font(.subheadline)
                                
                                Spacer()
                                    .frame(height: 40)
                            }
                            .frame(height: 350)
                        }
                    }
                    
                    Spacer()
                    
                    VStack {
                        if step < 5 {
                            Button(action: { withAnimation(.spring()) { step += 1 } }) {
                                Image(systemName: "arrow.forward")
                                    .font(.system(size: 24, weight: .bold))
                                    .foregroundStyle(.black)
                            }
                        } else {
                            Button(action: { dismiss() }) {
                                Text("I feel better")
                                    .font(.headline)
                                    .foregroundColor(.gray)
                                    .frame(width: 160, height: 50)
                                    .background(Color.white)
                                    .cornerRadius(25)
                                    .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
                            }
                        }
                    }
                    .frame(height: 120)
                    .padding(.bottom, 40)
                }  .navigationTitle("\"5,4,3,2,1\" Rule")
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
    Rule54321SheetView()
}
