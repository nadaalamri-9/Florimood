import SwiftUI
import Combine

struct BreatheSheetViewJoy: View {
    @Environment(\.dismiss) var dismiss

    @State private var isActive = false
    @State private var completion: CGFloat = 0.0
    @State private var totalTime: CGFloat = 30
    @State private var timeLeft: Int = 30

    let timer = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()
    let secondTimer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {

                Spacer()

                Text("Let’s slow this down")
                    .font(.subheadline)
                    .foregroundColor(Color(
                        red: 95/255,
                        green: 95/255,
                        blue: 95/255
                    ))
                    .multilineTextAlignment(.center)

                ZStack {
                    Circle()
                        .stroke(Color.gray.opacity(0.1), lineWidth: 10)
                        .frame(width: 200, height: 200)

                    Circle()
                        .trim(from: 0, to: completion)
                        .stroke(
                            Color(
                                red: 95/255,
                                green: 95/255,
                                blue: 95/255
                            ),
                            style: StrokeStyle(lineWidth: 12, lineCap: .round)
                        )
                        .frame(width: 200, height: 200)
                        .rotationEffect(.degrees(-90))

                    Image(.bee)
                        .resizable()
                        .frame(width: 35, height: 35)
                        .offset(y: -100)
                        .rotationEffect(.degrees(Double(completion * 360)))

                    // زر Start / التايمر
                    if !isActive {
                        Button {
                            withAnimation {
                                isActive = true
                            }
                        } label: {
                            Text("Start")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundColor(.black)
                                .frame(width: 100, height: 100)
                                .background(Color.gray.opacity(0.1))
                                .clipShape(Circle())
                        }
                    } else {
                        Text("\(timeLeft)")
                            .font(.system(size: 55, weight: .bold, design: .rounded))
                            .foregroundColor(.black)
                            .transition(.scale.combined(with: .opacity))
                    }
                }

                Text("Pay attention to what feels good in this moment")
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Button {
                    dismiss()
                } label: {
                    Text("I enjoyed it")
                        .font(.headline)
                        .foregroundColor(.gray)
                        .frame(width: 140, height: 44)
                        .background(Color.white)
                        .cornerRadius(16)
                        .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 6)
                }

                Spacer(minLength: 10)
            }
            .padding()
            .navigationTitle("Breathe with me")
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

        // حركة الدائرة (30 ثانية)
        .onReceive(timer) { _ in
            guard isActive else { return }

            withAnimation(.linear(duration: 0.1)) {
                completion += 0.1 / totalTime
                if completion >= 1 {
                    completion = 1
                    isActive = false
                }
            }
        }

        // العدّاد
        .onReceive(secondTimer) { _ in
            guard isActive else { return }

            if timeLeft > 0 {
                timeLeft -= 1
            }
        }
    }
}

#Preview {
    BreatheSheetViewJoy()
}
