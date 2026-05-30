import Foundation

enum PrinterType: String, CaseIterable, Codable {
    case fdm = "FDM (Пластиковая нить)"
    case resin = "Resin (Фотополимерная смола)"
}

enum ExperienceLevel: String, CaseIterable, Codable {
    case beginner = "Новичок"
    case intermediate = "Продвинутый"
    case pro = "Профессионал"
}

struct Printer: Identifiable, Codable {
    let id = UUID()
    let name: String
    let brand: String
    let type: PrinterType
    let price: Double
    let buildVolume: String
    let experienceLevel: ExperienceLevel
    let systemImage: String // Системная векторная иконка Apple
    let description: String
    let tags: [String]
}

struct PrinterData {
    static let samples: [Printer] = [
        // --- НОВИЧКИ ---
        Printer(
            name: "Ender-3 V3 SE", brand: "Creality", type: .fdm, price: 22000,
            buildVolume: "220 x 220 x 250 мм", experienceLevel: .beginner, systemImage: "printer.fill",
            description: "Народный хит. Идеален для первого знакомства с 3D-печатью, автоматическая калибровка.", tags: ["Бюджетный", "Хит", "Первый принтер"]
        ),
        Printer(
            name: "Bambu Lab A1 Mini", brand: "Bambu Lab", type: .fdm, price: 35000,
            buildVolume: "180 x 180 x 180 мм", experienceLevel: .beginner, systemImage: "printer.dotmatrix.fill",
            description: "Супер-надежный малыш. Печатает идеально сразу из коробки, очень тихий и умный.", tags: ["Plug & Play", "Тихий", "Мини"]
        ),
        Printer(
            name: "Kingroon KP3S Pro S1", brand: "Kingroon", type: .fdm, price: 18000,
            buildVolume: "200 x 200 x 200 мм", experienceLevel: .beginner, systemImage: "square.stack.3d.down.forward.fill",
            description: "Компактный трудяга на линейных направляющих. Лучший выбор при жестком бюджете.", tags: ["Супербюджет", "Компактный"]
        ),
        Printer(
            name: "Elegoo Mars 4", brand: "Elegoo", type: .resin, price: 29000,
            buildVolume: "153 x 77 x 175 мм", experienceLevel: .beginner, systemImage: "drop.keypad.fill",
            description: "Доступный фотополимерник с 9K разрешением. Минимальный порог входа в высокоточную печать.", tags: ["Для миниатюр", "9K Экран"]
        ),
        Printer(
            name: "Anycubic Kobra 2 Neo", brand: "Anycubic", type: .fdm, price: 24000,
            buildVolume: "220 x 220 x 250 мм", experienceLevel: .beginner, systemImage: "bolt.shield.fill",
            description: "Бюджетный принтер со скоростью печати до 250 мм/с. Обновленный прямой экструдер.", tags: ["Быстрый старт", "Доступный"]
        ),
        Printer(
            name: "Creality Ender-3 V3 KE", brand: "Creality", type: .fdm, price: 34000,
            buildVolume: "220 x 220 x 240 мм", experienceLevel: .beginner, systemImage: "gauge.with.needle.fill",
            description: "Продвинутая версия для новичков на базе ОС Creality OS. Скорость до 500 мм/с.", tags: ["На Сonnect", "Шустрый"]
        ),
        Printer(
            name: "Anycubic Photon Mono 2", brand: "Anycubic", type: .resin, price: 21000,
            buildVolume: "143 x 89 x 165 мм", experienceLevel: .beginner, systemImage: "eyedropper.halffull",
            description: "Простой и надежный LCD-принтер начального уровня с разрешением 4K+.", tags: ["Смола", "Дешевый"]
        ),

        // --- ПРОДВИНУТЫЕ ---
        Printer(
            name: "Bambu Lab P1S", brand: "Bambu Lab", type: .fdm, price: 95000,
            buildVolume: "256 x 256 x 256 мм", experienceLevel: .intermediate, systemImage: "shippingbox.fill",
            description: "Закрытый скоростной корпус. Печатает ABS, нейлоном и поликарбонатом без проблем.", tags: ["Топ продаж", "Скоростной", "Надежный"]
        ),
        Printer(
            name: "PICASO 3D Designer Classic", brand: "PICASO 3D", type: .fdm, price: 115000,
            buildVolume: "201 x 201 x 210 мм", experienceLevel: .intermediate, systemImage: "cpu.fill",
            description: "Отечественная классика с закрытой камерой. Идеален для школ, вузов и инженерных студий.", tags: ["Сделано в РФ", "Поддержка"]
        ),
        Printer(
            name: "Anycubic Photon Mono X 6Ks", brand: "Anycubic", type: .resin, price: 42000,
            buildVolume: "195 x 122 x 200 мм", experienceLevel: .intermediate, systemImage: "circle.hexagongrid.fill",
            description: "Большая область печати для смоляного принтера. Прекрасен для макетов и крупных фигурок.", tags: ["6K качество", "Средний размер"]
        ),
        Printer(
            name: "FlashForge Adventurer 5M Pro", brand: "FlashForge", type: .fdm, price: 68000,
            buildVolume: "220 x 220 x 220 мм", experienceLevel: .intermediate, systemImage: "camera.macro",
            description: "Закрытый корпус, быстрая смена сопел за 3 секунды, встроенная камера и фильтрация воздуха.", tags: ["Безопасный", "Камера"]
        ),
        Printer(
            name: "QIDI Tech X-Plus 3", brand: "QIDI Tech", type: .fdm, price: 89000,
            buildVolume: "280 x 280 x 270 мм", experienceLevel: .intermediate, systemImage: "thermometer.sun.fill",
            description: "Высокотемпературный экструдер (до 350°C) и активный подогрев камеры. Для прочных пластиков.", tags: ["Активная термокамера"]
        ),
        Printer(
            name: "Elegoo Saturn 4 Ultra", brand: "Elegoo", type: .resin, price: 65000,
            buildVolume: "218 x 122 x 220 мм", experienceLevel: .intermediate, systemImage: "sparkles",
            description: "Флагманский фотополимерник с откидной матрицей (Tilt-release) для молниеносной печати.", tags: ["12K Экран", "Автомиссии"]
        ),

        // --- ПРОФЕССИОНАЛЫ ---
        Printer(
            name: "Bambu Lab X1-Carbon", brand: "Bambu Lab", type: .fdm, price: 165000,
            buildVolume: "256 x 256 x 256 мм", experienceLevel: .pro, systemImage: "trophy.fill",
            description: "Ультимативный FDM-принтер со встроенным лидаром, ИИ-контролем первого слоя и углеволоконным корпусом.", tags: ["Лидар", "Умный ИИ", "Премиум"]
        ),
        Printer(
            name: "Hercules G3", brand: "Imprinta", type: .fdm, price: 299000,
            buildVolume: "300 x 300 x 400 мм", experienceLevel: .pro, systemImage: "hammer.fill",
            description: "Российский титан промышленного класса. Работает 24/7, жесткая механика, огромная область печати.", tags: ["Сделано в РФ", "Пром", "Большой"]
        ),
        Printer(
            name: "Original Prusa i3 MK4", brand: "Prusa Research", type: .fdm, price: 145000,
            buildVolume: "250 x 210 x 220 мм", experienceLevel: .pro, systemImage: "wrench.and.screwdriver.fill",
            description: "Мировой эталон стабильности. Безупречный тензодатчик для идеального первого слоя.", tags: ["Европа", "Неубиваемый"]
        ),
        Printer(
            name: "Formlabs Form 4", brand: "Formlabs", type: .resin, price: 580000,
            buildVolume: "200 x 125 x 210 мм", experienceLevel: .pro, systemImage: "cross.case.fill",
            description: "Выбор стоматологических клиник и ювелирных заводов. Промышленная точность и дорогие смолы.", tags: ["Стоматология", "Бизнес"]
        ),
        Printer(
            name: "Phrozen Sonic Mega 8K S", brand: "Phrozen", type: .resin, price: 240000,
            buildVolume: "330 x 185 x 300 мм", experienceLevel: .pro, systemImage: "guitars.fill",
            description: "Огромная ЖК-матрица для серийного производства фигурок или печати огромных цельных прототипов.", tags: ["Гигантский", "Серии"]
        ),
        Printer(
            name: "PICASO 3D XL", brand: "PICASO 3D", type: .fdm, price: 395000,
            buildVolume: "360 x 360 x 610 мм", experienceLevel: .pro, systemImage: "building.columns.fill",
            description: "Двухэкструдерный промышленный гигант из России. Печатает растворимыми поддержками сложные детали.", tags: ["2 Экструдера", "Высокий"]
        ),
        Printer(
            name: "Raise3D Pro3", brand: "Raise3D", type: .fdm, price: 590000,
            buildVolume: "300 x 300 x 300 мм", experienceLevel: .pro, systemImage: "shield.checkerboard",
            description: "Надежная производственная станция с двойным экструдером и полной автоматизацией рабочих процессов.", tags: ["Инженерия", "Двойная печать"]
        )
    ]
}
