import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    let nn = n
    let mm = m
    var a = Array<Array<Int64>>(nn, { _ => Array<Int64>(mm, { _ => 0 }) })
    let rowSum = Array<Int64>(nn, { _ => 0 })
    let colSum = Array<Int64>(mm, { _ => 0 })
    for (i in 0..nn) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        var rs = Int64(0)
        for (j in 0..mm) {
            a[i][j] = line[j]
            rs += line[j]
            colSum[j] += line[j]
        }
        rowSum[i] = rs
    }
    for (i in 0..nn) {
        for (j in 0..mm) {
            print(rowSum[i] + colSum[j] - a[i][j])
            if (j + 1 < mm) {
                print(" ")
            }
        }
        println()
    }
}
