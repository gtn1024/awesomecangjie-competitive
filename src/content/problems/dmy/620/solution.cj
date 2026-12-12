import std.collection.*
import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let q = Int64.parse(reader.readln().getOrThrow())
    var ids = ArrayList<Int64>()
    var durs = ArrayList<Int64>()
    var total: Int64 = 0
    var succ: Int64 = 0
    for (_ in 0..q) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        if (parts[0] == "+") {
            let id = Int64.parse(parts[1])
            let d = Int64.parse(parts[2])
            ids.add(id)
            durs.add(d)
            total += d
        } else {
            let d = Int64.parse(parts[1])
            if (total >= d) {
                succ += 1
                total -= d
                var rest = d
                while (rest > 0) {
                    let last = durs.size - 1
                    if (durs[last] > rest) {
                        durs[last] = durs[last] - rest
                        rest = 0
                    } else {
                        rest -= durs[last]
                        ids.remove(at: last)
                        durs.remove(at: last)
                    }
                }
            }
        }
    }
    println("${succ} ${total}")
    for (i in 0..ids.size) {
        println("${ids[i]} ${durs[i]}")
    }
}
