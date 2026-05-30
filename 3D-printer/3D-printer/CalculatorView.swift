import SwiftUI

struct CalculatorView: View {
    @State private var spoolPrice: String = "2000"
    @State private var spoolWeight: String = "1000"
    @State private var modelWeight: String = "150"
    @State private var printingHours: String = "5"
    @State private var electricityRate: String = "5.5"
    
    var plasticCost: Double {
        let price = Double(spoolPrice) ?? 0
        let totalW = Double(spoolWeight) ?? 1
        let modelW = Double(modelWeight) ?? 0
        return (price / totalW) * modelW
    }
    
    var electricityCost: Double {
        let hours = Double(printingHours) ?? 0
        let rate = Double(electricityRate) ?? 0
        return hours * 0.15 * rate
    }
    
    var totalCost: Double {
        return plasticCost + electricityCost
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                
                Form {
                    // Заменили текстовый смайлик на системную иконку монет
                    Section(header: Label("Параметры пластика", systemImage: "dollarsign.circle.fill")) {
                        HStack {
                            Text("Цена катушки")
                            Spacer()
                            TextField("Руб", text: $spoolPrice)
                                .keyboardType(.numberPad)
                                .multilineTextAlignment(.trailing)
                                .frame(width: 100)
                        }
                        HStack {
                            Text("Вес пластика (грамм)")
                            Spacer()
                            TextField("г", text: $spoolWeight)
                                .keyboardType(.numberPad)
                                .multilineTextAlignment(.trailing)
                                .frame(width: 100)
                        }
                    }
                    
                    // Заменили текстовый смайлик на системную иконку линейки
                    Section(header: Label("Параметры печати модели", systemImage: "ruler.fill")) {
                        HStack {
                            Text("Вес детали по слайсеру")
                            Spacer()
                            TextField("г", text: $modelWeight)
                                .keyboardType(.numberPad)
                                .multilineTextAlignment(.trailing)
                                .frame(width: 100)
                        }
                        HStack {
                            Text("Время печати (часов)")
                            Spacer()
                            TextField("ч", text: $printingHours)
                                .keyboardType(.numberPad)
                                .multilineTextAlignment(.trailing)
                                .frame(width: 100)
                        }
                    }
                    
                    // Заменили текстовый смайлик на системную иконку диаграммы
                    Section(header: Label("Итоговый расчет стоимости", systemImage: "chart.bar.doc.horizontal.fill")) {
                        ResultRow(title: "Пластик детали:", value: plasticCost, suffix: "₽")
                        ResultRow(title: "Энергопотребление:", value: electricityCost, suffix: "₽")
                        
                        HStack {
                            Text("Себестоимость:")
                                .font(.headline)
                            Spacer()
                            Text(String(format: "%.2f ₽", totalCost))
                                .font(.title3.bold())
                                .foregroundColor(.green)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Расчет печати") // Убрали смайлик из заговолка
        }
    }
}

struct ResultRow: View {
    let title: String
    let value: Double
    let suffix: String
    
    var body: some View {
        HStack {
            Text(title)
                .foregroundColor(.secondary)
            Spacer()
            Text(String(format: "%.2f %@", value, suffix))
                .fontWeight(.medium)
        }
    }
}
