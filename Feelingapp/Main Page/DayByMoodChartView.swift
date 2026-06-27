//
//  DayByMoodChartView.swift
//  Feelingapp
//
//  Created by Norah on 07/07/1447 AH.
//

import SwiftUI

struct DaysByMoodChartView: View {
    @EnvironmentObject var moodStore: MoodStore

    // عداد الشهر الحالي
    @State private var monthOffset: Int = 0

    private let maxY: Int = 30
    private let cardCorner: CGFloat = 26

    var body: some View {
        // مهم: يعتمد على moodStore عشان يتحدث تلقائياً
        let counts = moodCountsForCurrentMonth()

        ZStack {
            RoundedRectangle(cornerRadius: cardCorner, style: .continuous)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 6)

            GeometryReader { geo in
                let w = geo.size.width
                let h = geo.size.height

                // مناطق الرسم
                let leftAxisW: CGFloat = 52
                let bottomLabelH: CGFloat = 36
                let topPad: CGFloat = 18
                let rightPad: CGFloat = 16

                let plotX0 = leftAxisW
                let plotX1 = w - rightPad
                let plotY0 = topPad
                let plotY1 = h - bottomLabelH   // هذا هو خط القاعدة الحقيقي

                let plotW = plotX1 - plotX0
                let plotH = plotY1 - plotY0

                ZStack {
                    // 1) محاور متقطعة (الافقي صار على plotY1 = نفس قاعدة الأعمدة)
                    axisLines(plotX0: plotX0, plotY0: plotY0, plotY1: plotY1, plotX1: plotX1)

                    // 2) أرقام المحور
                    yAxisLabels(plotX0: plotX0, plotY0: plotY0, plotY1: plotY1)

                    // 3) الأعمدة
                    bars(
                        counts: counts,
                        plotX0: plotX0,
                        plotY0: plotY0,
                        plotY1: plotY1,
                        plotW: plotW,
                        plotH: plotH
                    )
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 14)
        }
        .frame(height: 240)
    }

    // MARK: - Axis

    private func axisLines(plotX0: CGFloat, plotY0: CGFloat, plotY1: CGFloat, plotX1: CGFloat) -> some View {
        ZStack {
            // خط عمودي يسار
            Path { p in
                p.move(to: CGPoint(x: plotX0, y: plotY0))
                p.addLine(to: CGPoint(x: plotX0, y: plotY1))
            }
            .stroke(style: StrokeStyle(lineWidth: 2, dash: [6, 6]))
            .foregroundColor(.black.opacity(0.25))

            // خط أفقي تحت (قاعدة الأعمدة بالضبط)
            Path { p in
                p.move(to: CGPoint(x: plotX0, y: plotY1))
                p.addLine(to: CGPoint(x: plotX1, y: plotY1))
            }
            .stroke(style: StrokeStyle(lineWidth: 2, dash: [6, 6]))
            .foregroundColor(.black.opacity(0.25))
        }
    }

    private func yAxisLabels(plotX0: CGFloat, plotY0: CGFloat, plotY1: CGFloat) -> some View {
        let ticks = [0, 5, 10, 15, 20, 25, 30]

        return ZStack {
            ForEach(ticks, id: \.self) { t in
                let y = mapY(t, plotY0: plotY0, plotY1: plotY1)

                Text("\(t)")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.black.opacity(0.7))
                    .position(x: plotX0 - 24, y: y)
            }
        }
    }

    private func mapY(_ value: Int, plotY0: CGFloat, plotY1: CGFloat) -> CGFloat {
        // value 0 -> plotY1 (أسفل) ، value maxY -> plotY0 (أعلى)
        let v = CGFloat(value)
        let maxV = CGFloat(maxY)
        let t = (maxV - v) / maxV
        return plotY0 + t * (plotY1 - plotY0)
    }

    // MARK: - Bars

    private func bars(
        counts: [Mood: Int],
        plotX0: CGFloat,
        plotY0: CGFloat,
        plotY1: CGFloat,
        plotW: CGFloat,
        plotH: CGFloat
    ) -> some View {

        // ألوانك (مثل اللي أرسلتيها)
        let items: [(Mood, String, String, Color)] = [
            (.joy, "Joy", "Joy", Color(red: 255/255, green: 245/255, blue: 165/255)),   // FFF5A5
            (.sadness, "Sadness", "Sadness", Color(red: 210/255, green: 228/255, blue: 239/255)), // D2E4EF
            (.fear, "Fear", "Fear", Color(red: 234/255, green: 241/255, blue: 210/255)), // EAF1D2
            (.anger, "Anger", "Anger", Color(red: 255/255, green: 135/255, blue: 142/255)) // FF878E
        ]

        let barW: CGFloat = 42   // ✅ نحّفتها (كان 50)
        let gap = (plotW - (barW * 4)) / 3 - 8

        return ZStack {
            ForEach(Array(items.enumerated()), id: \.offset) { idx, item in
                let mood = item.0
                let label = item.1
                let img = item.2
                let color = item.3

                let value = min(counts[mood, default: 0], maxY)
                let rawH = (CGFloat(value) / CGFloat(maxY)) * plotH
                let barH: CGFloat = (value == 0) ? 4 : max(10, rawH)

                let x = plotX0 + 12 + (barW / 2) + CGFloat(idx) * (barW + gap)

                // ✅ جسم العمود: مثبت من تحت على plotY1 (نفس خط المتقطع)
                ZStack {
                    RoundedTopRectangle(radius: 18)
                        .fill(color)
                        .frame(width: barW, height: barH)

                    RoundedTopRectangle(radius: 18)
                        .stroke(Color.black.opacity(0.04), lineWidth: 1)
                        .frame(width: barW, height: barH)
                }
                .position(x: x, y: plotY1 - (barH / 2))
                
                // ✅ رقم الأيام فوق البار
               /* Text("\(value)")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.black.opacity(0.75))
                    .position(x: x, y: (plotY1 - barH) - 2)*/

                // ✅ صورة فوق العمود
                Image(img)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 58, height: 58)
                    .position(x: x, y: (plotY1 - barH) - 24)

                // ✅ اللابل تحت (بدون ما نغير شكلها)
                Text(label)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.black.opacity(0.75))
                    .position(x: x, y: plotY1 + 22)
            }
        }
    }

    // MARK: - Counts from MoodStore

    private func moodCountsForCurrentMonth() -> [Mood: Int] {
        var result: [Mood: Int] = [.joy: 0, .sadness: 0, .fear: 0, .anger: 0]

        let cal = Calendar.current
        let monthDate = cal.date(byAdding: .month, value: monthOffset, to: Date()) ?? Date()
        let start = cal.date(from: cal.dateComponents([.year, .month], from: monthDate)) ?? monthDate
        let range = cal.range(of: .day, in: .month, for: start) ?? 1..<31

        for day in range {
            if let date = cal.date(byAdding: .day, value: day - 1, to: start) {
                let m = moodStore.mood(for: date)
                if result[m] != nil {
                    result[m, default: 0] += 1
                }
            }
        }
        return result
    }
}

// MARK: - Shape: Rounded only TOP corners

struct RoundedTopRectangle: Shape {
    var radius: CGFloat = 18

    func path(in rect: CGRect) -> Path {
        let r = min(radius, min(rect.width, rect.height) / 2)

        var p = Path()
        p.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.minY + r))
        p.addQuadCurve(to: CGPoint(x: rect.minX + r, y: rect.minY),
                       control: CGPoint(x: rect.minX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX - r, y: rect.minY))
        p.addQuadCurve(to: CGPoint(x: rect.maxX, y: rect.minY + r),
                       control: CGPoint(x: rect.maxX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        p.closeSubpath()
        return p
    }
}
