import std.convert.*
import std.collection.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    var sumA: Int64 = 0
    for (i in 0..n) {
        if (i % 2 == 0) {
            sumA += a[i]
        } else {
            sumA -= a[i]
        }
    }
    var sumB: Int64 = 0
    for (x in b) {
        sumB += x
    }

    if ((sumA + sumB) % 2 != 0) {
        println("No")
        return
    }
    let x = (sumA + sumB) / 2
    let t = (n + 1) / 2
    let k = n / 2
    let nn = n

    // 枚举左半部分（下标 0..k-1）的所有子集，按选中个数存和
    let sets = Array<HashSet<Int64>>(k + 1, { _ => HashSet<Int64>() })
    for (mask in 0..(1 << k)) {
        var cnt = 0
        var sum: Int64 = 0
        var m = mask
        var idx = 0
        while (m > 0) {
            if (m % 2 == 1) {
                sum += b[idx]
                cnt += 1
            }
            idx += 1
            m /= 2
        }
        sets[cnt].add(sum)
    }

    // 枚举右半部分（下标 k..n-1）的所有子集，查左半能否补齐
    let r = nn - k
    for (mask in 0..(1 << r)) {
        var cnt = 0
        var sum: Int64 = 0
        var m = mask
        var idx = k
        while (m > 0) {
            if (m % 2 == 1) {
                sum += b[idx]
                cnt += 1
            }
            idx += 1
            m /= 2
        }
        let c1 = t - cnt
        if (c1 >= 0 && c1 <= k && sets[c1].contains(x - sum)) {
            println("Yes")
            return
        }
    }
    println("No")
}
