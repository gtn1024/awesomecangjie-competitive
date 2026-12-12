import std.console.*
import std.convert.*

func solve(reader: ConsoleReader): Unit {
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    if (m == 1) {
        var total: Int64 = 0
        for (i in 0..n) {
            total += a[i]
        }
        println(if (total == b[0]) { "Yes" } else { "No" })
        return
    }

    var prefix: Int64 = 0
    var left: Int64 = 0
    while (left < n && prefix < b[0]) {
        prefix += a[left]
        left += 1
    }

    var possible = prefix == b[0] && left + m - 2 < n
    var i: Int64 = 1
    while (possible && i < m - 1) {
        if (a[left + i - 1] != b[i]) {
            possible = false
        }
        i += 1
    }

    var suffix: Int64 = 0
    var j = left + m - 2
    while (possible && j < n) {
        suffix += a[j]
        j += 1
    }
    if (suffix != b[m - 1]) {
        possible = false
    }

    println(if (possible) { "Yes" } else { "No" })
}

main() {
    let reader = Console.stdIn
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve(reader)
    }
}
