import SwiftUI
struct StreakSheetView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var streakManager: StreakManager

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                Text("Help your flower bloom each day!")
                    .font(.title3)
                    .foregroundStyle(Color(
                        red: 95/255,
                        green: 95/255,
                        blue: 95/255
                    ))

                Image(streakManager.phaseImageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width:250, height:250)
                    .padding(.horizontal,-150)

                Text("\(streakManager.streak) Days streak!")
                    .foregroundColor(Color(
                        red: 95/255,
                        green: 95/255,
                        blue: 95/255
                    ))

                ProgressView(
                    value: Double(streakManager.streak),
                    total: 30
                )// الخط

                .tint(Color(
                    red: 95/255,
                    green: 95/255,
                    blue: 95/255
                ))
               
                

                .frame(width: 250)
                
            }
            .navigationTitle("Streak")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                }
            }
        }
       

    }
}

/* Button("DEBUG Reset") {
 streakManager.resetDebugStreak()
}
 
 
 Button("DEBUG +1 Day") {
     streakManager.debugIncreaseStreak()
 }.padding()
 .background(Color.red.opacity(0.2))
 .cornerRadius(12)
 
 */
