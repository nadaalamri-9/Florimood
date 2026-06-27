//
//  DayReflectionSheet.swift
//  Feelingapp
//
//  Created by Norah on 07/07/1447 AH.
//

import SwiftUI
import UIKit

struct DayReflectionSheet: View {
    
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var moodStore: MoodStore
    let date: Date

    @State private var diaryText: String = ""
    @State private var mood: Mood = .none
    @State private var memoryImage: UIImage? = nil
    @State private var showMoodPicker = false

    var body: some View {
        NavigationStack {
            VStack {
                Text(date.formatted(date: .long, time: .omitted))
                    .foregroundStyle(.secondary)
            }

            VStack(alignment: .leading, spacing: 18) {

                // Today's Memory
                Text("Today's Memory")
                    .font(.headline)

                if let img = memoryImage {
                    Image(uiImage: img)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 270)
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                } else {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.gray.opacity(0.12))
                        .frame(height: 180)
                        .overlay(
                            Image(systemName: "camera.fill")
                                .font(.system(size: 28))
                                .foregroundColor(.gray.opacity(0.6))
                        )
                }

                // Today's Diary
                Text("Today's Diary")
                    .font(.headline)

                Text(diaryText.isEmpty ? "No diary written yet." : diaryText)
                    .font(.body)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                    .background(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(Color.gray.opacity(0.3))
                    )

                // Today's Feeling
                Text("Today's Feeling")
                    .font(.headline)

                ZStack(alignment: .topTrailing) {

                    // صورة الشعور
                    if let imgName = mood.imageName {
                        Image(imgName)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 95, height: 95)
                    } else {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.gray.opacity(0.10))
                            .frame(width: 95, height: 95)
                    }

                    // زر القلم
                    Button {
                        showMoodPicker = true
                    } label: {
                        Image(systemName: "pencil")
                            .font(.system(size: 22))
                            .foregroundColor(.black)
                            .background(
                                Circle()
                                    .fill(Color.white)
                            )
                    }
                    .offset(x: 6, y: 2)
                }
                .frame(maxWidth: .infinity)



                Spacer(minLength: 10)
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .topLeading)
            .navigationTitle("Day Reflection")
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
            .onAppear {
                diaryText = moodStore.diary(for: date)
                mood = moodStore.mood(for: date)
                memoryImage = moodStore.image(for: date)
            }
            .sheet(isPresented: $showMoodPicker) {
                MoodPickerView { selectedMood in
                    moodStore.updateMood(selectedMood, for: date)
                    mood = selectedMood
                    showMoodPicker = false
                }
            }
        }
    }
}
struct MoodPickerView: View {
    @Environment(\.dismiss) var dismiss
    let onSelect: (Mood) -> Void

    private let columns = [
        GridItem(.flexible(), spacing: 24),
        GridItem(.flexible(), spacing: 24)
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                // خلفية بيضاء كاملة
                Color.white
                    .ignoresSafeArea()

                VStack(spacing: 20) {

                    // صورة فوق مع ظل
                    Image("moodFlower")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120, height: 120)
                        .shadow(color: .black.opacity(0.08), radius: 8, y: 4)

                    // المشاعر (2 × 2)
                    LazyVGrid(columns: columns, spacing: 15) {
                        ForEach(Mood.allCases.filter { $0 != .none }, id: \.self) { m in
                            Button {
                                onSelect(m)
                                dismiss()
                            } label: {
                                Image(m.imageName!)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 100, height: 100)
                                    .padding(16)
                                    .background(
                                        Circle()
                                            .fill(Color.gray.opacity(0.08))
                                    )
                                    .shadow(color: .black.opacity(0.06), radius: 4, y: 2)
                            }
                        }
                    }

                    Spacer(minLength: 10)
                }
                .padding()
            }
            .navigationTitle("Edit your feeling")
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
            }.padding(.top,-100)
        }
        .presentationDetents([.medium])
    }
}
