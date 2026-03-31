import SwiftUI

/// The primary home screen — a year-in-pixels calendar where each drink day
/// shows a tiny boba cup icon, creating a colorful mosaic of your year in drinks.
struct DiaryView: View {
    @State private var selectedYear: Int = 2021
    @State private var selectedDay: DiaryDay?
    @State private var showingDetail = false

    private let entries: [DrinkEntry] = MockData.entries

    // Available years derived from data
    private var availableYears: [Int] {
        let years = Set(entries.map { Calendar.current.component(.year, from: $0.date) })
        return years.sorted()
    }

    // Entries grouped by (year, month, day)
    private var entriesByDate: [DateKey: [DrinkEntry]] {
        Dictionary(grouping: entries) { entry in
            let cal = Calendar.current
            return DateKey(
                year: cal.component(.year, from: entry.date),
                month: cal.component(.month, from: entry.date),
                day: cal.component(.day, from: entry.date)
            )
        }
    }

    var body: some View {
        ZStack {
            Color(hex: "121212")
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                headerView
                    .padding(.top, 8)
                    .padding(.bottom, 4)

                // Year grid
                ScrollView(.vertical, showsIndicators: false) {
                    yearGridView
                        .padding(.horizontal, 4)
                        .padding(.bottom, 40)
                }
            }
        }
        .sheet(item: $selectedDay) { day in
            DayDetailSheet(entries: day.entries)
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
    }

    // MARK: - Header

    private var headerView: some View {
        VStack(spacing: 4) {
            // Year selector
            if availableYears.count > 1 {
                yearSelector
            }

            // Title
            Text(yearTitle)
                .font(.system(.title2, design: .serif))
                .fontWeight(.medium)
                .foregroundStyle(.white)

            Text("a year in drinks \u{2728}")
                .font(.system(.caption, design: .serif))
                .foregroundStyle(Color.white.opacity(0.5))
                .padding(.bottom, 4)

            // Stats bar
            statsBar
        }
    }

    private var yearTitle: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .spellOut
        return formatter.string(from: NSNumber(value: selectedYear)) ?? "\(selectedYear)"
    }

    private var yearSelector: some View {
        HStack(spacing: 16) {
            Button {
                if let idx = availableYears.firstIndex(of: selectedYear), idx > 0 {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        selectedYear = availableYears[idx - 1]
                    }
                }
            } label: {
                Image(systemName: "chevron.left")
                    .font(.caption)
                    .foregroundStyle(availableYears.first == selectedYear ? .clear : .white.opacity(0.5))
            }
            .disabled(availableYears.first == selectedYear)

            Text(String(selectedYear))
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundStyle(.white.opacity(0.7))
                .monospacedDigit()

            Button {
                if let idx = availableYears.firstIndex(of: selectedYear), idx < availableYears.count - 1 {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        selectedYear = availableYears[idx + 1]
                    }
                }
            } label: {
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundStyle(availableYears.last == selectedYear ? .clear : .white.opacity(0.5))
            }
            .disabled(availableYears.last == selectedYear)
        }
    }

    private var statsBar: some View {
        let yearEntries = entries.filter { Calendar.current.component(.year, from: $0.date) == selectedYear }
        let drinkDays = Set(yearEntries.map { Calendar.current.component(.dayOfYear, from: $0.date) }).count
        let streak = currentStreak(year: selectedYear)

        return HStack(spacing: 20) {
            statItem(value: "\(yearEntries.count)", label: "drinks")
            statItem(value: "\(drinkDays)", label: "days")
            if streak > 1 {
                statItem(value: "\(streak)", label: "streak")
            }
        }
        .padding(.vertical, 6)
    }

    private func statItem(value: String, label: String) -> some View {
        HStack(spacing: 4) {
            Text(value)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundStyle(.white.opacity(0.8))
                .monospacedDigit()
            Text(label)
                .font(.caption2)
                .foregroundStyle(.white.opacity(0.4))
        }
    }

    // MARK: - Year Grid

    private let months = [
        "Jan", "Feb", "Mar", "Apr", "May", "Jun",
        "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ]

    private var yearGridView: some View {
        let cupWidth: CGFloat = 22
        let cupHeight: CGFloat = 30
        let hSpacing: CGFloat = 1
        let vSpacing: CGFloat = 4
        let labelWidth: CGFloat = 30

        return VStack(spacing: 0) {
            // Day number header
            HStack(spacing: hSpacing) {
                Color.clear.frame(width: labelWidth, height: 12)
                ForEach(1...31, id: \.self) { day in
                    Text("\(day)")
                        .font(.system(size: 7, weight: .medium, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.3))
                        .frame(width: cupWidth, height: 12)
                }
            }
            .padding(.bottom, 2)

            // Month rows
            ForEach(1...12, id: \.self) { month in
                HStack(spacing: hSpacing) {
                    // Month label
                    Text(months[month - 1])
                        .font(.system(size: 8, weight: .medium, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.4))
                        .frame(width: labelWidth, alignment: .trailing)

                    // Day cells
                    ForEach(1...31, id: \.self) { day in
                        let key = DateKey(year: selectedYear, month: month, day: day)
                        let dayEntries = entriesByDate[key]
                        let isValidDay = isValid(month: month, day: day, year: selectedYear)

                        if isValidDay {
                            if let dayEntries, !dayEntries.isEmpty {
                                // Drink day — show cup icon
                                ZStack(alignment: .topTrailing) {
                                    BobaCupIcon(entry: dayEntries.last!)
                                        .frame(width: cupWidth, height: cupHeight)

                                    // Multi-drink badge
                                    if dayEntries.count > 1 {
                                        Text("\(dayEntries.count)")
                                            .font(.system(size: 6, weight: .bold))
                                            .foregroundStyle(.white)
                                            .padding(1.5)
                                            .background(Color(hex: "e85d75"))
                                            .clipShape(Circle())
                                            .offset(x: 2, y: -2)
                                    }
                                }
                                .onTapGesture {
                                    selectedDay = DiaryDay(entries: dayEntries)
                                }
                            } else {
                                // Empty day
                                RoundedRectangle(cornerRadius: 2)
                                    .fill(Color.white.opacity(0.03))
                                    .frame(width: cupWidth, height: cupHeight)
                            }
                        } else {
                            // Invalid day (e.g., Feb 30)
                            Color.clear
                                .frame(width: cupWidth, height: cupHeight)
                        }
                    }
                }
                .padding(.vertical, vSpacing / 2)
            }
        }
    }

    // MARK: - Helpers

    private func isValid(month: Int, day: Int, year: Int) -> Bool {
        let components = DateComponents(year: year, month: month, day: day)
        guard let date = Calendar.current.date(from: components) else { return false }
        return Calendar.current.component(.month, from: date) == month
    }

    private func currentStreak(year: Int) -> Int {
        let cal = Calendar.current
        let yearEntries = entries.filter { cal.component(.year, from: $0.date) == year }
        let drinkDays = Set(yearEntries.map { cal.component(.dayOfYear, from: $0.date) }).sorted()

        guard !drinkDays.isEmpty else { return 0 }

        var maxStreak = 1
        var current = 1
        for i in 1..<drinkDays.count {
            if drinkDays[i] == drinkDays[i - 1] + 1 {
                current += 1
                maxStreak = max(maxStreak, current)
            } else {
                current = 1
            }
        }
        return maxStreak
    }
}

// MARK: - Supporting Types

struct DateKey: Hashable {
    let year: Int
    let month: Int
    let day: Int
}

struct DiaryDay: Identifiable {
    let id = UUID()
    let entries: [DrinkEntry]
}

// MARK: - Preview

#Preview {
    DiaryView()
        .preferredColorScheme(.dark)
}
