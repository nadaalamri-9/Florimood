//
//  MainTabView.swift
//  Feelingapp
//
//  Created by Norah on 02/07/1447 AH.
//

import SwiftUI

struct MainTabView: View {
    
    @EnvironmentObject var moodStore: MoodStore
    
    var body: some View {
        NavigationStack {
            TabView {
                MainPage() //الموجود في صفحة ال(mood)
                    .tabItem {
                        Image(systemName: "face.smiling")
                        Text("Mood")
                    }

                MonthView()  //الموجود في صفحة ال(calendar)
                    .tabItem {
                        Image(systemName: "calendar")
                        Text("Calendar")
                    }
            }
            .tint(Color(
                red: 74/255,
                green: 74/255,
                blue: 74/255
            ))//لون الايقونه اذا تم الضغط عليها
            
            //حذف الصورة والدايري
           /*.onAppear {
                let today = Date()
                moodStore.setDiary("", for: today)
                moodStore.setImage(nil, for: today)
            }*/ 
        }
        //اشعار مرة في اليوم الساعه ٩ مساء
       .onAppear {
            NotificationManager.shared.requestPermission()
            NotificationManager.shared.scheduleDailyReminder()
        }
        
        //تست الاشعارات
      /*.onAppear {
            NotificationManager.shared.requestPermission()
            NotificationManager.shared.scheduleTestNotification()
        }*/
    }
      
}


#Preview {
    MainTabView()
        .environmentObject(MoodStore())
}
