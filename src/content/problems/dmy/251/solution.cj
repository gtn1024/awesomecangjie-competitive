import std.convert.*
import std.env.*
import std.sort.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var money = first[1]
    let prices = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(prices)

    var count: Int64 = 0
    for (price in prices) {
        if (price > money) {
            break
        }
        money -= price
        count += 1
    }
    println(count)
}
