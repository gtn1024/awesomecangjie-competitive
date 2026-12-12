import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let price = Int64.parse(reader.readln().getOrThrow())

    var answer = price + 5
    if (price >= 100) {
        answer -= 20
    }

    println(answer)
}
