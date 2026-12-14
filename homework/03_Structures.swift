struct Workout {
    let name: String
    let kilometers: Double
    var minutes: Double

    // Для примера дистанция задана положительным числом.
    var pace: Double {
        return minutes / kilometers
    }
}

let original = Workout(name: "Вечерняя пробежка",
                       kilometers: 5, minutes: 30)
// Присваивание структуры создаёт независимое значение.
var corrected = original
corrected.minutes = 27.5

print(original.name)
print("Исходный темп — \(original.pace) мин/км")
print("Уточнённый темп — \(corrected.pace) мин/км")
