import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let firstLine = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = firstLine[0]
    let q = firstLine[1]
    let h = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let diff = Array<Int64>(n + 2, { _ => 0 })
    var i = 0
    while (i < q) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let l = line[0]
        let r = line[1]
        diff[l] = diff[l] + 1
        diff[r + 1] = diff[r + 1] - 1
        i++
    }
    var cur = Int64(0)
    var j = 1
    while (j <= n) {
        cur = cur + diff[j]
        if (j > 1) {
            print(" ")
        }
        print(cur % h[j - 1])
        j++
    }
    println()
}
