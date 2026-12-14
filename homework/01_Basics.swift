func pace(kilometers: Double, minutes: Double) -> Double {
    return minutes / kilometers
}

// Дистанция в километрах, время в минутах.
let distance: Double = 5
let duration: Double = 27.5
let result = pace(kilometers: distance, minutes: duration)

print("Дистанция — \(distance) км")
print("Время — \(duration) мин")
print("Темп — \(result) мин/км")
