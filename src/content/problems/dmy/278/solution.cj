import std.convert.*
import std.console.*
import std.collection.*

func solve(reader: ConsoleReader): Unit {
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    // 两个 map：mp0 记录偶数位（下标 %2==0），mp1 记录奇数位（下标 %2==1）每个值最后出现位置（1-based）
    var mp0 = HashMap<Int64, Int64>()
    var mp1 = HashMap<Int64, Int64>()
    var i: Int64 = 0
    while (i < n) {
        let idx = i + 1
        let v = a[i]
        if (idx % 2 == 1) {
            mp1[v] = idx
        } else {
            mp0[v] = idx
        }
        i += 1
    }
    if (n % 2 == 0) {
        println(0)
        return
    }
    var ii: Int64 = 0
    while (ii < n) {
        let i1 = ii + 1
        var j1 = i1 + 1
        while (j1 <= n) {
            let jPar = j1 % 2
            let target = 2 * a[j1 - 1] - a[i1 - 1]
            var kpos: Int64 = -1
            if (jPar == 1) {
                if (mp0.contains(target)) {
                    kpos = mp0[target]
                }
            } else {
                if (mp1.contains(target)) {
                    kpos = mp1[target]
                }
            }
            if (kpos > j1) {
                println(0)
                return
            }
            j1 += 2
        }
        ii += 1
    }
    println(1)
}

main() {
    let reader = Console.stdIn
    let t = Int64.parse(reader.readln().getOrThrow())
    var c: Int64 = 0
    while (c < t) {
        solve(reader)
        c += 1
    }
}
