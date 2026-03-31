import SwiftUI

/// Detail sheet shown when tapping a diary cell.
/// Shows the detailed cup illustration and entry metadata.
struct DayDetailSheet: View {
    let entries: [DrinkEntry]
    @Environment(\.dismiss) private var dismiss

    private var primaryEntry: DrinkEntry {
        entries.last ?? entries[0]
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Cup illustration
                    DetailedCupView(entry: primaryEntry)
                        .frame(width: 180, height: 260)
                        .padding(.top, 8)

                    // Drink info
                    VStack(spacing: 8) {
                        Text(primaryEntry.specialtyName ?? primaryEntry.drink)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundStyle(.primary)

                        if primaryEntry.specialtyName != nil {
                            Text(primaryEntry.drink)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        Text(primaryEntry.store)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    // Rating
                    if let rating = primaryEntry.rating {
                        HStack(spacing: 3) {
                            ForEach(1...5, id: \.self) { star in
                                Image(systemName: star <= rating ? "star.fill" : "star")
                                    .font(.caption)
                                    .foregroundStyle(star <= rating ? Color(hex: "f9a256") : Color.gray.opacity(0.3))
                            }
                        }
                    }

                    // Details grid
                    detailGrid
                        .padding(.horizontal)

                    // Toppings
                    if !primaryEntry.toppings.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Toppings")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .textCase(.uppercase)
                                .tracking(1)

                            HStack(spacing: 8) {
                                ForEach(primaryEntry.toppings) { topping in
                                    toppingChip(topping)
                                }
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                    }

                    // Garnish
                    if let garnish = primaryEntry.garnish {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Garnish")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .textCase(.uppercase)
                                .tracking(1)

                            Text(garnish)
                                .font(.body)
                                .foregroundStyle(.primary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                    }

                    // Notes
                    if let notes = primaryEntry.notes, !notes.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Notes")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .textCase(.uppercase)
                                .tracking(1)

                            Text(notes)
                                .font(.body)
                                .foregroundStyle(.primary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                    }

                    // Multi-drink indicator
                    if entries.count > 1 {
                        VStack(spacing: 12) {
                            Divider()
                            Text("\(entries.count) drinks this day")
                                .font(.caption)
                                .foregroundStyle(.secondary)

                            ForEach(entries) { entry in
                                HStack(spacing: 12) {
                                    BobaCupIcon(entry: entry)
                                        .frame(width: 28, height: 38)

                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(entry.drink)
                                            .font(.subheadline)
                                            .fontWeight(.medium)
                                        Text(entry.store)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }

                                    Spacer()

                                    if let rating = entry.rating {
                                        HStack(spacing: 1) {
                                            Image(systemName: "star.fill")
                                                .font(.caption2)
                                                .foregroundStyle(Color(hex: "f9a256"))
                                            Text("\(rating)")
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                    }

                    Spacer(minLength: 20)
                }
            }
            .background(Color(hex: "1a1a1a"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(formattedDate)
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button { dismiss() } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
    }

    // MARK: - Detail Grid

    private var detailGrid: some View {
        let items: [(String, String)] = [
            ("Size", primaryEntry.size ?? "—"),
            ("Temp", primaryEntry.temp.rawValue),
            ("Ice", primaryEntry.iceLevel.rawValue),
            ("Sweet", primaryEntry.sweetness.map { "\($0)%" } ?? "—"),
            ("Dairy", primaryEntry.dairy ?? "None"),
            ("Price", primaryEntry.price.map { String(format: "$%.2f", $0) } ?? "—"),
        ]

        return LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 3), spacing: 12) {
            ForEach(items, id: \.0) { label, value in
                VStack(spacing: 4) {
                    Text(label)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .textCase(.uppercase)
                    Text(value)
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundStyle(.primary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
        }
    }

    // MARK: - Topping Chip

    private func toppingChip(_ topping: ToppingEntry) -> some View {
        let config = Toppings.config(for: topping.name)
        return HStack(spacing: 4) {
            Circle()
                .fill(config?.color ?? .gray)
                .frame(width: 8, height: 8)
            Text(topping.name)
                .font(.caption)
            if topping.quantity == .light {
                Text("(light)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(Color.white.opacity(0.08))
        .clipShape(Capsule())
    }

    // MARK: - Helpers

    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMMM d, yyyy"
        return formatter.string(from: primaryEntry.date)
    }
}
