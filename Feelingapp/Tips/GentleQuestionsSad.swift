//
//  GentleQuestionsSheetView 2.swift
//  sadness
//
//  Created by شيماء سعد القرني on 05/07/1447 AH.
//

//
//  GentleQuestionsFear.swift
//  Feelingapp
//
//  Created by Norah on 05/07/1447 AH.
//

import SwiftUI

// واجهة الأسئلة (Gentle Questions)
struct GentleQuestionsSheetView2: View {
    @Environment(\.dismiss) var dismiss
    @State private var answer1 = ""
    @State private var answer2 = ""
    @State private var answer3 = ""

    var body: some View {
        NavigationStack{
            VStack(spacing: 0) {
                
        Spacer()
                Text("Take it slowly")
                    .font(.headline)
                    .foregroundColor(.gray)
                    .padding(.bottom, 40)
                VStack(spacing: 20) {
                    VStack(spacing: 20) {
                        questionBox(q: "What feels heavy right now?", text: $answer1)
                        questionBox(q: "Do you remember when this feeling began?", text: $answer2)
                        questionBox(q: "What might help you right now?", text: $answer3)
                    }

                }
                .padding(.horizontal, 30)
                
                Spacer()
                
                Button(action: { dismiss() }) {
                    Text("I feel better")
                        .font(.headline)
                        .foregroundColor(.gray)
                        .frame(width: 160, height: 50)
                        .background(Color.white)
                        .cornerRadius(25)
                        .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
                }
                .padding(.bottom, 150)
            }   .navigationTitle("Gentle Questions")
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
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(red: 248/255, green: 248/255, blue: 248/255))
        }
    }
        
    func questionBox(q: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(q)
                .font(.system(size: 17, weight: .semibold))
                .foregroundColor(.black.opacity(0.8))

            TextField("You can answer here...", text: text)
                .font(.subheadline)
                .foregroundColor(.gray.opacity(0.6))

            Divider()
        }
    }

    }

#Preview {
    GentleQuestionsSheetView()
}

