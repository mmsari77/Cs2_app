import Foundation

// Протокол для сервиса (Закрывает требование 2.4 - Protocols)
protocol DataServiceProtocol {
    func fetchGrenades() async throws -> [Grenade]
}

class DataService: DataServiceProtocol {
    
    // Эмуляция сетевого запроса (Networking)
    func fetchGrenades() async throws -> [Grenade] {
        // 1. Имитируем задержку сети (1 секунда), чтобы было видно ProgressView
        try await Task.sleep(nanoseconds: 1 * 1_000_000_000)
        
        // 2. Возвращаем моковые данные (JSON Structure)
        // Координаты X и Y (от 0.0 до 1.0) указывают, где на картинке будет кнопка
        return [
            // --- MIRAGE ---
            Grenade(
                id: "m1",
                mapName: "Mirage",
                name: "Window Smoke",
                type: .smoke,
                x: 0.45, y: 0.52, // Центр карты
                description: "Hold D, aim at the door frame, jump-throw.",
                videoURL: "https://www.youtube.com/watch?v=example"
            ),
            Grenade(
                id: "m2",
                mapName: "Mirage",
                name: "Stairs Smoke",
                type: .smoke,
                x: 0.60, y: 0.45,
                description: "Stand on the ledge, aim between the wood planks.",
                videoURL: "https://www.youtube.com/watch?v=example"
            ),
            Grenade(
                id: "m3",
                mapName: "Mirage",
                name: "Connector Flash",
                type: .flash,
                x: 0.50, y: 0.60,
                description: "Simple left-click throw while running.",
                videoURL: "https://www.youtube.com/watch?v=example"
            ),
            
            // --- DUST 2 ---
            Grenade(
                id: "d1",
                mapName: "Dust 2",
                name: "X-Box Smoke",
                type: .smoke,
                x: 0.35, y: 0.55,
                description: "Throw from T-Spawn to cover mid.",
                videoURL: "https://www.youtube.com/watch?v=example"
            ),
            Grenade(
                id: "d2",
                mapName: "Dust 2",
                name: "Long Corner Molotov",
                type: .molotov,
                x: 0.85, y: 0.20,
                description: "Run and throw to clear the car position.",
                videoURL: "https://www.youtube.com/watch?v=example"
            ),
            
            // --- INFERNO ---
            Grenade(
                id: "i1",
                mapName: "Inferno",
                name: "Coffins Smoke",
                type: .smoke,
                x: 0.25, y: 0.30,
                description: "Aim at the antenna, simple throw.",
                videoURL: "https://www.youtube.com/watch?v=example"
            )
        ]
    }
}
