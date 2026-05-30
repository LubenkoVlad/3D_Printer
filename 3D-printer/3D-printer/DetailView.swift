import SwiftUI

struct DetailView: View {
    let printer: Printer
    @Environment(\.dismiss) var dismiss
    
    private func formatRubles(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        return (formatter.string(from: NSNumber(value: Int(value))) ?? "") + " ₽"
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 24)
                            .fill(LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .frame(height: 180)
                        VStack(spacing: 12) {
                            Image(systemName: printer.systemImage)
                                .font(.system(size: 55))
                                .foregroundColor(.white)
                            Text(printer.name).font(.title2.bold()).foregroundColor(.white)
                        }
                    }
                    
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Бренд").font(.caption.bold()).foregroundColor(.secondary)
                            Text(printer.brand).font(.title3.bold())
                        }
                        Spacer()
                        Text(formatRubles(printer.price)).font(.title2.bold()).foregroundColor(.blue)
                    }
                    
                    Divider()
                    Text(printer.description).foregroundColor(.secondary)
                    Divider()
                    
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Спецификации:").font(.headline)
                        
                        Label("Область печати: \(printer.buildVolume)", systemImage: "cube.transparent.fill")
                        Label("Технология: \(printer.type.rawValue)", systemImage: "gearshape.fill")
                        Label("Уровень: \(printer.experienceLevel.rawValue)", systemImage: "person.2.fill")
                    }
                    .font(.subheadline)
                    .foregroundColor(.primary)
                }.padding()
            }
            .toolbar { Button("Закрыть") { dismiss() } }
        }
    }
}
