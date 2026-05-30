import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            ContentView()
                .tabItem {
                    // Заменили текстовый значок на системную иконку принтера
                    Label("Подборщик", systemImage: "printer.fill")
                }
            
            CalculatorView()
                .tabItem {
                    // Системная иконку калькулятора (плюс/минус) для второй вкладки
                    Label("Калькулятор", systemImage: "plus.forwardslash.minus")
                }
        }
    }
}
