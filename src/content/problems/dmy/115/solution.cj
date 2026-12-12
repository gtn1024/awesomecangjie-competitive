import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let x = Int64.parse(reader.readln().getOrThrow())
    var r: Int64 = 0
    var idx: Int64 = 0
    if (x <= 114) {
        // Round 1..19, 每场 6 题
        r = (x - 1) / 6 + 1
        idx = (x - 1) % 6
    } else {
        // Round 20, 共 7 题 (115..121)
        r = 20
        idx = x - 115
    }
    let letters = Array<String>(7, { i => String.fromUtf8(Array<UInt8>(1, { _ => UInt8(65 + i) })) })
    println("R${r}${letters[idx]}")
}
