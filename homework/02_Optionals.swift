// Double? допускает число или отсутствие результата (nil).
func checkedPace(kilometers: Double, minutes: Double) -> Double? {
    guard kilometers.isFinite, minutes.isFinite,
          kilometers > 0, minutes > 0 else {
        return nil
    }

    let result = minutes / kilometers
    guard result.isFinite, result > 0 else {
        return nil
    }
    return result
}

func showPace(kilometers: Double, minutes: Double) {
    print("Данные — \(kilometers) км, \(minutes) мин")
    if let result = checkedPace(kilometers: kilometers, minutes: minutes) {
        print("Темп — \(result) мин/км")
    } else {
        print("Темп вычислить невозможно")
    }
}

showPace(kilometers: 5, minutes: 27.5)
showPace(kilometers: 0, minutes: 27.5)
showPace(kilometers: 5, minutes: -1)
