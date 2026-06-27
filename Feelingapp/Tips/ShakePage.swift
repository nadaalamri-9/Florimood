//
//  ShakePage.swift
//  Feelingapp
//
//  Created by Norah on 06/07/1447 AH.
//

import SwiftUI
import AVFoundation

// MARK: - Shake Sheet
struct AngerShakeFullSheet: View {

    @Environment(\.dismiss) private var dismiss

    @State private var secondsLeft: Int = 30
    @State private var timer: Timer?
    @State private var wiggle: Bool = false

    @State private var audioPlayer: AVAudioPlayer?

    var body: some View {
        ZStack {
            Color.appBG.ignoresSafeArea()

            VStack(spacing: 0) {

                // Header
                HStack {
                    Button { close() } label: {
                        Image(systemName: "xmark")
                            .foregroundStyle(Color.darkText)
                            .padding(10)
                            .background(Color.white.opacity(0.9))
                            .clipShape(Circle())
                    }

                    Spacer()

                    Text("Shake it off")
                        .font(.headline.bold())
                        .foregroundStyle(Color.darkText)

                    Spacer()
                    Color.clear.frame(width: 42, height: 42)
                }
                .padding(.horizontal, 18)
                .padding(.top, 12)

                Spacer()

                // Content
                VStack(spacing: 14) {

                    Text("Let it out")
                        .font(.subheadline)
                        .foregroundColor(.darkText.opacity(0.75))

                    Image(.dans)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 160, height: 160)
                        .rotationEffect(.degrees(wiggle ? -8 : 8))
                        .offset(x: wiggle ? -3 : 3)
                        .animation(
                            .easeInOut(duration: 0.35)
                                .repeatForever(autoreverses: true),
                            value: wiggle
                        )

                    Text("\(secondsLeft) seconds")
                        .font(.caption)
                        .foregroundColor(.darkText.opacity(0.7))

                    Text("Let your body move freely")
                        .font(.subheadline.weight(.semibold))
                        .foregroundColor(.darkText)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 28)
                }

                Spacer()

                // Button
                Button { close() } label: {
                    Text("I feel better")
                        .font(.headline.bold())
                        .foregroundColor(.darkText)
                        .frame(width: 190, height: 48)
                        .background(Color.white.opacity(0.92))
                        .clipShape(
                            RoundedRectangle(
                                cornerRadius: 18,
                                style: .continuous
                            )
                        )
                        .shadow(
                            color: .black.opacity(0.15),
                            radius: 1,
                            x: 0,
                            y: 5
                        )
                }
                .padding(.bottom, 40)
            }
        }
        .onAppear {
            wiggle = true
            startTimer()
            playSound()
        }
        .onDisappear {
            stopTimer()
            stopSound()
        }
    }

    // MARK: - Timer
    private func startTimer() {
        stopTimer()
        secondsLeft = 30

        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { t in
            if secondsLeft > 0 {
                secondsLeft -= 1
            } else {
                t.invalidate()
                stopSound()
            }
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    // MARK: - Sound
    private func playSound() {
        guard let url = Bundle.main.url(forResource: "anger_drums", withExtension: "mp3") else {
            print("❌ الصوت غير موجود")
            return
        }

        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.numberOfLoops = -1   // تكرار مستمر
            audioPlayer?.volume = 0.9
            audioPlayer?.play()
        } catch {
            print("❌ خطأ في تشغيل الصوت")
        }
    }

    private func stopSound() {
        audioPlayer?.stop()
        audioPlayer = nil
    }

    // MARK: - Close
    private func close() {
        stopTimer()
        stopSound()
        dismiss()
    }
}
