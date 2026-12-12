import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let T = Int64.parse(line[0])
    for (_ in 0..T) {
        solve(reader)
    }
}

func solve(reader: ConsoleReader): Unit {
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let N = Int64.parse(nm[0])
    let M = Int64.parse(nm[1])
    let big = Array<Array<Int64>>(Int64(N), { _ =>
        reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    })
    let nm2 = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(nm2[0])
    let m = Int64.parse(nm2[1])
    let small = Array<Array<Int64>>(Int64(n), { _ =>
        reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    })
    let rowEnd = N - n
    let colEnd = M - m
    var found = false
    var r = Int64(0)
    while (r <= rowEnd && !found) {
        var c = Int64(0)
        while (c <= colEnd && !found) {
            var ok = true
            var i = Int64(0)
            while (i < n && ok) {
                var j = Int64(0)
                while (j < m && ok) {
                    if (big[r + i][c + j] != small[i][j]) {
                        ok = false
                    }
                    j++
                }
                i++
            }
            if (ok) {
                found = true
            }
            c++
        }
        r++
    }
    println(if (found) { "Yes" } else { "No" })
}
