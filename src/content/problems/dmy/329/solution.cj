import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    let water = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let capacity = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    for (i in 0..(n - 1)) {
        let poured = min(water[i], capacity[i + 1] - water[i + 1])
        water[i] -= poured
        water[i + 1] += poured
    }

    for (i in 0..n) {
        if (i > 0) {
            print(" ")
        }
        print(water[i])
    }
    println()
}
