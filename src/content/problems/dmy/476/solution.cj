import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let r = first[1]
    var a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let nn = n
    var t: Int64 = 0
    while (t < r) {
        var odd = Array<Bool>(nn, { _ => false })
        var i: Int64 = 0
        while (i < nn) {
            odd[i] = a[i] % 2 == 1
            i += 1
        }
        var b = Array<Int64>(nn, { _ => 0 })
        i = 0
        while (i < nn) {
            var v = a[i]
            if (odd[i]) {
                v -= 1
            }
            if (i > 0 && odd[i - 1]) {
                v += 1
            }
            b[i] = v
            i += 1
        }
        a = b
        t += 1
    }
    var j: Int64 = 0
    while (j < nn) {
        if (j > 0) {
            print(" ")
        }
        print(a[j])
        j += 1
    }
    println()
}
