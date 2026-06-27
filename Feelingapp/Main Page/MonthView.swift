//
//  MonthView.swift
//  Feelingapp
//
//  Created by Norah on 07/07/1447 AH.
//
//
//  MonthView.swift
//  FloryMood
//
//  Created by Nada ALamri on 05/07/1447 AH.
//


import SwiftUI

struct MonthView: View {
    @StateObject private var store = MoodStore()
    var body: some View {
        ZStack(alignment: .topLeading) {
            // خلفية الشاشة
            Color(
                red: 246/255,
                green: 244/255,
                blue: 241/255)
            .ignoresSafeArea()
            VStack(alignment: .leading, spacing: 12){
                
                //عنوان الصفحه
                Text("Monthly Calendar")
                    .font(.title2)
                    .bold()
                    .padding(.top,20)
                
                //عنوان الكالندر
                Text("Your Mood Garden")
                    .font(.callout)
                
                //الكالندر
                VStack(alignment: .leading){
                    CalendarView()
                    
                    //عنوان البار
                VStack(alignment: .leading){
                Text("Days by Mood")
                    .font(.callout)
                    .padding(.top,12)
                //بار عدد الايام لكل شعور خلال الشهر
                VStack(alignment: .leading, spacing: 12){
                    DaysByMoodChartView()
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
        }
        
    }
}

#Preview {
    MonthView()
        .environmentObject(MoodStore())
        
}
