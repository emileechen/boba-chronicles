import SwiftUI
import SwiftData

struct LogEntryForm: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @Query(sort: \DrinkType.name) private var drinkTypes: [DrinkType]
    @Query(sort: \ToppingType.name) private var toppingTypes: [ToppingType]
    @Query(sort: \GarnishType.name) private var garnishTypes: [GarnishType]
    @Query(sort: \Shop.name) private var shops: [Shop]

    @State private var date = Date()
    @State private var selectedDrink: DrinkType?
    @State private var isMilkVariant = false
    @State private var drinkPickerSelection = ""  // encodes "id" or "id-milk"
    @State private var specialtyName = ""
    @State private var temp: Temperature = .cold
    @State private var isBlended = false
    @State private var iceLevel: IceLevel = .regular
    @State private var selectedShop: Shop?
    @State private var shopName = ""
    @State private var dairy: Dairy = .none
    @State private var sweetness: Double = 100
    @State private var price: Double?
    @State private var rating: Int?
    @State private var size: DrinkSize = .medium
    @State private var orderNotes = ""
    @State private var notes = ""
    @State private var selectedGarnish: GarnishType?

    // Progressive toppings (0-3)
    @State private var topping1: ToppingType?
    @State private var topping1Qty: ToppingQuantity = .regular
    @State private var topping2: ToppingType?
    @State private var topping2Qty: ToppingQuantity = .regular
    @State private var topping3: ToppingType?
    @State private var topping3Qty: ToppingQuantity = .regular

    /// Flattened list of picker options: (drinkType, isMilkVariant, displayName)
    private var drinkPickerOptions: [(DrinkType, Bool, String)] {
        var options: [(DrinkType, Bool, String)] = []
        for drink in drinkTypes where !drink.isArchived {
            if drink.hasMilkVariant {
                options.append((drink, false, drink.name))
                options.append((drink, true, drink.milkVariantName))
            } else {
                options.append((drink, false, drink.name))
            }
        }
        return options.sorted { $0.2 < $1.2 }
    }

    private var canSave: Bool {
        selectedDrink != nil
    }

    var body: some View {
        NavigationStack {
            Form {
                shopSection
                drinkSection
                detailsSection
                toppingsSection
                garnishSection
                notesSection
            }
            .navigationTitle("New Drink")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .disabled(!canSave)
                }
            }
        }
    }

    // MARK: - Sections

    private var drinkSection: some View {
        Section("Drink") {
            Picker("Drink", selection: $drinkPickerSelection) {
                Text("Select a drink").tag("")
                ForEach(drinkPickerOptions, id: \.2) { drinkType, milkVariant, name in
                    let tag = milkVariant ? "\(drinkType.id)-milk" : drinkType.id.uuidString
                    Text(name).tag(tag)
                }
            }
            .onChange(of: drinkPickerSelection) { _, newValue in
                guard !newValue.isEmpty else {
                    selectedDrink = nil
                    isMilkVariant = false
                    return
                }
                let isMilk = newValue.hasSuffix("-milk")
                let idString = isMilk ? String(newValue.dropLast(5)) : newValue
                if let id = UUID(uuidString: idString),
                   let drink = drinkTypes.first(where: { $0.id == id }) {
                    selectedDrink = drink
                    isMilkVariant = isMilk
                    dairy = isMilk ? .regular : drink.defaultDairy
                }
            }

            if selectedDrink?.hasMilkVariant == true {
                Toggle("Milk variant", isOn: $isMilkVariant)
                    .onChange(of: isMilkVariant) { _, withMilk in
                        dairy = withMilk ? .regular : .none
                    }
            }

            TextField("Specialty name (optional)", text: $specialtyName)
        }
    }

    private var detailsSection: some View {
        Section("Details") {
            Picker("Temperature", selection: $temp) {
                ForEach(Temperature.allCases, id: \.self) { t in
                    Text(t.rawValue.capitalized).tag(t)
                }
            }
            .pickerStyle(.segmented)

            if temp == .cold {
                Toggle("Blended", isOn: $isBlended)

                Picker("Ice", selection: $iceLevel) {
                    ForEach(IceLevel.allCases, id: \.self) { level in
                        Text(level.rawValue.capitalized).tag(level)
                    }
                }
            }

            Picker("Size", selection: $size) {
                Text("OS").tag(DrinkSize.oneSize)
                Text("S").tag(DrinkSize.small)
                Text("M").tag(DrinkSize.medium)
                Text("L").tag(DrinkSize.large)
            }
            .pickerStyle(.segmented)

            if dairy != .none || selectedDrink?.defaultDairy == .none {
                Picker("Dairy", selection: $dairy) {
                    ForEach(Dairy.allCases, id: \.self) { d in
                        Text(d.rawValue.capitalized).tag(d)
                    }
                }
            }

            Picker("Sweetness", selection: $sweetness) {
                Text("None · 0%").tag(0.0)
                Text("Light · 25%").tag(25.0)
                Text("Half · 50%").tag(50.0)
                Text("Less · 75%").tag(75.0)
                Text("Standard · 100%").tag(100.0)
                Text("Extra · 125%").tag(125.0)
            }

            HStack {
                Text("Rating")
                Spacer()
                RatingPicker(rating: $rating)
            }

            TextField("Price", value: $price, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                .keyboardType(.decimalPad)
        }
    }

    private var shopSection: some View {
        Section {
            DatePicker("Date", selection: $date, displayedComponents: .date)

            if shops.isEmpty {
                TextField("Shop name", text: $shopName)
            } else {
                Picker("Shop", selection: $selectedShop) {
                    Text("None").tag(nil as Shop?)
                    ForEach(shops) { shop in
                        Text(shop.name).tag(shop as Shop?)
                    }
                }
                if selectedShop == nil {
                    TextField("Or enter a new shop", text: $shopName)
                }
            }
        }
    }

    private var toppingsSection: some View {
        Section("Toppings") {
            ToppingRow(
                label: "Topping",
                selection: $topping1,
                quantity: $topping1Qty,
                options: toppingTypes
            )

            if topping1 != nil {
                ToppingRow(
                    label: "Topping 2",
                    selection: $topping2,
                    quantity: $topping2Qty,
                    options: toppingTypes
                )
            }

            if topping2 != nil {
                ToppingRow(
                    label: "Topping 3",
                    selection: $topping3,
                    quantity: $topping3Qty,
                    options: toppingTypes
                )
            }
        }
    }

    private var garnishSection: some View {
        Section("Garnish") {
            Picker("Garnish", selection: $selectedGarnish) {
                Text("None").tag(nil as GarnishType?)
                ForEach(garnishTypes.filter { !$0.isArchived }) { garnish in
                    Text(garnish.name).tag(garnish as GarnishType?)
                }
            }
        }
    }

    private var notesSection: some View {
        Section("Notes") {
            TextField("Order notes", text: $orderNotes, axis: .vertical)
                .lineLimit(2...4)
            TextField("Personal notes", text: $notes, axis: .vertical)
                .lineLimit(2...4)
        }
    }

    // MARK: - Save

    private func save() {
        let entry = DrinkEntry(date: date, drink: selectedDrink)
        entry.specialtyName = specialtyName.isEmpty ? nil : specialtyName
        entry.temp = temp
        entry.isBlended = temp == .cold ? isBlended : false
        entry.iceLevel = temp == .cold ? iceLevel : .none
        entry.dairy = dairy
        entry.sweetness = Int(sweetness)
        entry.price = price
        entry.rating = rating
        entry.size = size
        entry.orderNotes = orderNotes
        entry.notes = notes
        entry.garnish = selectedGarnish

        // Shop: use selected or create new
        if let shop = selectedShop {
            entry.shop = shop
        } else if !shopName.isEmpty {
            let newShop = Shop(name: shopName, colorHex: "#888888")
            modelContext.insert(newShop)
            entry.shop = newShop
        }

        // Toppings
        var toppings: [EntryTopping] = []
        if let t = topping1 {
            toppings.append(EntryTopping(toppingType: t, quantity: topping1Qty, sortOrder: 0))
        }
        if let t = topping2 {
            toppings.append(EntryTopping(toppingType: t, quantity: topping2Qty, sortOrder: 1))
        }
        if let t = topping3 {
            toppings.append(EntryTopping(toppingType: t, quantity: topping3Qty, sortOrder: 2))
        }
        for topping in toppings {
            modelContext.insert(topping)
        }
        entry.toppings = toppings

        modelContext.insert(entry)
        dismiss()
    }
}

// MARK: - Supporting Views

private struct ToppingRow: View {
    let label: String
    @Binding var selection: ToppingType?
    @Binding var quantity: ToppingQuantity
    let options: [ToppingType]

    var body: some View {
        Picker(label, selection: $selection) {
            Text("None").tag(nil as ToppingType?)
            ForEach(options.filter { !$0.isArchived }) { topping in
                Text(topping.name).tag(topping as ToppingType?)
            }
        }

        if selection != nil {
            Picker("Amount", selection: $quantity) {
                Text("Regular").tag(ToppingQuantity.regular)
                Text("Light").tag(ToppingQuantity.light)
            }
            .pickerStyle(.segmented)
        }
    }
}

private struct RatingPicker: View {
    @Binding var rating: Int?

    var body: some View {
        HStack(spacing: 4) {
            ForEach(1...5, id: \.self) { star in
                Image(systemName: star <= (rating ?? 0) ? "star.fill" : "star")
                    .foregroundStyle(star <= (rating ?? 0) ? .yellow : .gray)
                    .onTapGesture {
                        rating = rating == star ? nil : star
                    }
            }
        }
    }
}
