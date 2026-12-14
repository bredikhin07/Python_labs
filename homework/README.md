# Примеры к реферату «Основы Swift»

Четыре программы компилируются по отдельности. Откройте эту папку в
Visual Studio Code или Terminal.

```sh
swiftc --version
mkdir -p build
swiftc 01_Basics.swift -o build/01_Basics
./build/01_Basics
```

Сборка и запуск всех примеров:

```sh
mkdir -p build
for source in *.swift; do
    name="${source%.swift}"
    swiftc "$source" -o "build/$name" && "./build/$name" || break
done
```

- 01_Basics.swift — тип Double, константы и функции.
- 02_Optionals.swift — Double?, guard и if let.
- 03_Structures.swift — вычисляемое свойство и семантика значения.
- 04_Collections.swift — массив, замыкания и filter, map, reduce.

Темп 5.5 мин/км соответствует 5 минутам 30 секундам на километр.
