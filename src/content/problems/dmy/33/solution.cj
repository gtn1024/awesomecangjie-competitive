import std.collection.*
import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let m = Int64.parse(reader.readln().getOrThrow())
    let vec = ArrayList<ArrayList<Int64>>(n + 1, { _ => ArrayList<Int64>() })
    for (_ in 0..m) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
        let u = line[0]
        let v = line[1]
        if (u < v) {
            vec[v].add(u)
        } else {
            vec[u].add(v)
        }
    }
    let cls = Array<Int64>(n + 1, { _ => 0 })
    var sum1: Int64 = 0
    var sum2: Int64 = 0
    for (x in 1..(n + 1)) {
        var has1 = false
        var has2 = false
        for (y in vec[x]) {
            if (cls[y] == 1) {
                has1 = true
            } else if (cls[y] == 2) {
                has2 = true
            }
        }
        if (has1 && has2) {
            cls[x] = -1
            println(-1)
        } else if (has1) {
            cls[x] = 2
            sum2 = sum2 + a[x - 1]
            println(2)
        } else if (has2) {
            cls[x] = 1
            sum1 = sum1 + a[x - 1]
            println(1)
        } else {
            if (sum1 <= sum2) {
                cls[x] = 1
                sum1 = sum1 + a[x - 1]
                println(1)
            } else {
                cls[x] = 2
                sum2 = sum2 + a[x - 1]
                println(2)
            }
        }
    }
}
