//
//  CalenderView.swift
//  Feelingapp
//
//  Created by Norah on 07/07/1447 AH.
//

import SwiftUI

struct CalendarView: View {
    @EnvironmentObject var moodStore: MoodStore

    // Month navigation
    @State private var monthOffset: Int = 0

    // DayReflection sheet (open only when date is ready)
    @State private var selectedDate: IdentifiableDate? = nil

    // Sunday first
    private let calendar: Calendar = {
        var cal = Calendar.current
        cal.firstWeekday = 1 // Sunday
        return cal
    }()

    private let weekDays = ["Sun","Mon","Tue","Wed","Thu","Fri","Sat"]

    // Card sizing (fixed) — 6 weeks
    private let cardWidth: CGFloat = 361
    private let cardHeight: CGFloat = 300
    private let cornerRadius: CGFloat = 24

    // Layout tuning
    private let outerPadding: CGFloat = 14
    private let headerRowHeight: CGFloat = 28
    private let weekRowHeight: CGFloat = 18
    private let headerToWeekGap: CGFloat = 10
    private let weekToGridGap: CGFloat = 10
    private let gridRowSpacing: CGFloat = 6
    private let gridColSpacing: CGFloat = 6

    var body: some View {
        let monthDate = monthDateForOffset()
        let cellHeight = gridCellHeight()

        ZStack {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(Color.white)

            VStack(spacing: 0) {

                // Header
                HStack {
                    Button { monthOffset -= 1 } label: {
                        Image(systemName: "chevron.left")
                            .font(.headline)
                    }

                    Spacer()

                    Text(monthTitle(for: monthDate))
                        .font(.headline)
                        .fontWeight(.semibold)

                    Spacer()

                    Button { monthOffset += 1 } label: {
                        Image(systemName: "chevron.right")
                            .font(.headline)
                    }
                }
                .frame(height: headerRowHeight)
                .padding(.horizontal, outerPadding)
                .padding(.top, outerPadding)

                Spacer().frame(height: headerToWeekGap)

                // Weekdays
                HStack(spacing: gridColSpacing) {
                    ForEach(weekDays, id: \.self) { d in
                        Text(d)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity)
                    }
                }
                .frame(height: weekRowHeight)
                .padding(.horizontal, outerPadding)

                Spacer().frame(height: weekToGridGap)

                // Grid (42)
                let cells = monthCells(for: monthDate)

                LazyVGrid(
                    columns: Array(repeating: GridItem(.flexible(), spacing: gridColSpacing), count: 7),
                    spacing: gridRowSpacing
                ) {
                    ForEach(Array(cells.enumerated()), id: \.offset) { _, date in
                        dayCell(date, cellHeight: cellHeight, monthDate: monthDate)
                    }
                }
                .padding(.horizontal, outerPadding)

                Spacer(minLength: 0)
            }
        }
        .frame(width: cardWidth, height: cardHeight)
        .shadow(radius: 2)
        .sheet(item: $selectedDate) { item in
            DayReflectionSheet(date: item.date)
                .environmentObject(moodStore)
                .presentationDetents([.large])
        }
    }

    // MARK: - Cell

    @ViewBuilder
    private func dayCell(_ date: Date?, cellHeight: CGFloat, monthDate: Date) -> some View {
        if let date, isSameMonth(date, monthDate) {
            Button {
                // open sheet only after setting date
                selectedDate = IdentifiableDate(date: date)
            } label: {
                let mood = moodStore.mood(for: date)

                // ✅ مساحة ثابتة للوردة فوق (حتى لو ما فيه ورده)
                let flowerSlotHeight = cellHeight * 0.55

                VStack(spacing: 2) {

                    // ✅ مكان ثابت فوق لكل الأيام
                    ZStack {
                        if let img = mood.imageName {
                            Image(img)
                                .resizable()
                                .scaledToFit()
                                .frame(height: flowerSlotHeight * 1.90)
                        } else {
                            Color.clear
                        }
                    }
                    .frame(height: flowerSlotHeight)

                    // ✅ رقم اليوم ثابت تحت (ما يتأثر إذا فيه ورده أو لا)
                    Text("\(calendar.component(.day, from: date))")
                        .font(.system(size: 13, weight: .regular))
                        .foregroundStyle(.primary)

                    Spacer(minLength: 0)
                }
                .frame(maxWidth: .infinity)
                .frame(height: cellHeight)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
        } else {
            Color.clear.frame(height: cellHeight)
        }
    }

    // MARK: - Date helpers

    private func monthDateForOffset() -> Date {
        calendar.date(byAdding: .month, value: monthOffset, to: Date()) ?? Date()
    }

    private func monthTitle(for date: Date) -> String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "en_US_POSIX")
        f.dateFormat = "MMMM yyyy"
        return f.string(from: date)
    }

    private func startOfMonth(_ date: Date) -> Date {
        let comps = calendar.dateComponents([.year, .month], from: date)
        return calendar.date(from: comps) ?? date
    }

    private func daysInMonth(for date: Date) -> Int {
        calendar.range(of: .day, in: .month, for: date)?.count ?? 30
    }

    private func isSameMonth(_ a: Date, _ b: Date) -> Bool {
        let ca = calendar.dateComponents([.year, .month], from: a)
        let cb = calendar.dateComponents([.year, .month], from: b)
        return ca.year == cb.year && ca.month == cb.month
    }

    private func leadingBlankCount(for monthDate: Date) -> Int {
        let start = startOfMonth(monthDate)
        let weekday = calendar.component(.weekday, from: start) // 1=Sun
        return (weekday - calendar.firstWeekday + 7) % 7
    }

    private func monthCells(for monthDate: Date) -> [Date?] {
        let start = startOfMonth(monthDate)
        let blanks = leadingBlankCount(for: monthDate)
        let count = daysInMonth(for: monthDate)

        var result: [Date?] = Array(repeating: nil, count: 42)
        for day in 0..<count {
            let index = blanks + day
            if index < 42 {
                result[index] = calendar.date(byAdding: .day, value: day, to: start)
            }
        }
        return result
    }

    private func gridCellHeight() -> CGFloat {
        let used =
        outerPadding + headerRowHeight + headerToWeekGap +
        weekRowHeight + weekToGridGap +
        outerPadding

        let gridAvailable = max(0, cardHeight - used)
        let totalRowSpacings = gridRowSpacing * 5
        return (gridAvailable - totalRowSpacings) / 6
    }
}

// helper for sheet(item:)
struct IdentifiableDate: Identifiable {
    let id = UUID()
    let date: Date
}
