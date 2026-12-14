struct Workout {
    let name: String
    let kilometers: Double
}

let workouts = [
    Workout(name: "Вторник", kilometers: 3),
    Workout(name: "Четверг", kilometers: 5),
    Workout(name: "Суббота", kilometers: 8)
]

// Отбираем тренировки по нижней границе дистанции.
let longWorkouts = workouts.filter { workout in
    workout.kilometers >= 5
}
let longDistances = longWorkouts.map { workout in
    workout.kilometers
}
let longTotal = longDistances.reduce(0.0) { sum, distance in
    sum + distance
}
let allTotal = workouts.map { $0.kilometers }.reduce(0.0, +)

print("Всего тренировок — \(workouts.count)")
print("Общий километраж — \(allTotal) км")
print("Тренировки от 5 км — \(longWorkouts.count)")
print("Их дистанции — \(longDistances) км")
print("Их суммарная дистанция — \(longTotal) км")
