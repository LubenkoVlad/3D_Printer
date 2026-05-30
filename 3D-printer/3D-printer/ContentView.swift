import SwiftUI

struct ContentView: View {
    @State private var selectedType: PrinterType = .fdm
    @State private var selectedLevel: ExperienceLevel = .beginner
    @State private var maxPrice: Double = 50000
    @State private var selectedPrinter: Printer? = nil
    
    private var priceRange: ClosedRange<Double> {
        switch selectedLevel {
        case .beginner: return 15000...50000
        case .intermediate: return 40000...150000
        case .pro: return 100000...600000
        }
    }
    
    var filteredPrinters: [Printer] {
        PrinterData.samples.filter { printer in
            printer.type == selectedType &&
            printer.experienceLevel == selectedLevel &&
            printer.price <= maxPrice
        }
    }
    
    private func formatRubles(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        return (formatter.string(from: NSNumber(value: Int(value))) ?? "") + " ₽"
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        FilterSection(title: "Технология печати") {
                            Picker("Тип", selection: $selectedType.animation(.spring())) {
                                ForEach(PrinterType.allCases, id: \.self) { type in
                                    Text(type.rawValue).tag(type)
                                }
                            }
                            .pickerStyle(.segmented)
                        }
                        
                        FilterSection(title: "Ваш уровень опыта") {
                            HStack(spacing: 12) {
                                ForEach(ExperienceLevel.allCases, id: \.self) { level in
                                    LevelButton(level: level, isSelected: selectedLevel == level) {
                                        withAnimation(.spring()) {
                                            selectedLevel = level
                                            maxPrice = level == .beginner ? 50000 : (level == .intermediate ? 150000 : 600000)
                                        }
                                    }
                                }
                            }
                        }
                        
                        FilterSection(title: "Бюджет для уровня «\(selectedLevel.rawValue)»") {
                            VStack(spacing: 8) {
                                HStack {
                                    Text(formatRubles(maxPrice))
                                        .font(.title3.bold())
                                        .foregroundColor(.blue)
                                    Spacer()
                                    Text("макс: \(formatRubles(priceRange.upperBound))")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                Slider(value: $maxPrice.animation(.easeInOut), in: priceRange, step: 1000)
                                    .accentColor(.blue)
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Рекомендуемые модели (\(filteredPrinters.count))")
                                .font(.title2.bold())
                            
                            if filteredPrinters.isEmpty {
                                EmptyResultsView()
                            } else {
                                ForEach(filteredPrinters) { printer in
                                    PrinterCard(printer: printer)
                                        .onTapGesture { selectedPrinter = printer }
                                        .transition(.asymmetric(insertion: .scale.combined(with: .opacity), removal: .opacity))
                                }
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("3D-Подбор")
            .sheet(item: $selectedPrinter) { printer in DetailView(printer: printer) }
        }
    }
}

struct FilterSection<Content: View>: View {
    let title: String
    let content: Content
    init(title: String, @ViewBuilder content: () -> Content) { self.title = title; self.content = content() }
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title).font(.headline).foregroundColor(.secondary)
            content.padding().background(Color(.secondarySystemGroupedBackground)).cornerRadius(16).shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 5)
        }
    }
}

struct LevelButton: View {
    let level: ExperienceLevel; let isSelected: Bool; let action: () -> Void
    var body: some View {
        Button(action: action) {
            Text(level.rawValue).font(.subheadline).fontWeight(.medium).foregroundColor(isSelected ? .white : .primary)
                .padding(.vertical, 12).frame(maxWidth: .infinity).background(isSelected ? Color.blue : Color(.systemFill)).cornerRadius(12)
        }
    }
}

struct PrinterCard: View {
    let printer: Printer
    
    private func formatRubles(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        return (formatter.string(from: NSNumber(value: Int(value))) ?? "") + " ₽"
    }
    
    var body: some View {
        HStack(spacing: 16) {
            // Круглая плашка с красивой цветной иконкой Apple вместо квадрата
            ZStack {
                Circle()
                    .fill(LinearGradient(colors: [.blue.opacity(0.12), .purple.opacity(0.12)], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(width: 55, height: 55)
                
                Image(systemName: printer.systemImage)
                    .font(.title3)
                    .foregroundStyle(LinearGradient(colors: [.blue, .purple], startPoint: .top, endPoint: .bottom))
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(printer.brand).font(.system(size: 9, weight: .black)).foregroundColor(.secondary).kerning(1.0)
                Text(printer.name).font(.headline)
                Text(printer.buildVolume).font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            Text(formatRubles(printer.price)).font(.subheadline.bold()).foregroundColor(.blue)
        }
        .padding().background(Color(.secondarySystemGroupedBackground)).cornerRadius(16).shadow(color: Color.black.opacity(0.03), radius: 5, x: 0, y: 2)
    }
}

struct EmptyResultsView: View {
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "magnifyingglass.circle.fill")
                .font(.largeTitle)
                .foregroundColor(.gray)
            Text("Ничего не найдено").font(.headline)
            Text("Сдвиньте ползунок стоимости немного правее.").font(.subheadline).foregroundColor(.secondary)
        }.frame(maxWidth: .infinity).padding(.vertical, 30)
    }
}
