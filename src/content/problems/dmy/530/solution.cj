import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(head[0])
    let q = Int64.parse(head[1])
    let nn = n

    let typ = Array<Int64>(nn + 1, { _ => 0 })
    let val = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 1..=n) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        if (parts[0] == "ADD") {
            typ[i] = 0
            val[i] = Int64.parse(parts[1])
        } else {
            typ[i] = 1
        }
    }

    // 前缀 f_i(x) = preA[i] * x + preB[i]
    let preA = Array<Int64>(nn + 1, { _ => 1 })
    let preB = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 1..=n) {
        if (typ[i] == 0) {
            preA[i] = preA[i - 1]
            preB[i] = preB[i - 1] + val[i]
        } else {
            preA[i] = -preA[i - 1]
            preB[i] = -preB[i - 1]
        }
    }

    // 后缀 g_i(x) = sufC[i] * x + sufD[i]，g_{n+1} 为恒等
    let sufC = Array<Int64>(nn + 2, { _ => 1 })
    let sufD = Array<Int64>(nn + 2, { _ => 0 })
    var i = n
    while (i >= 1) {
        if (typ[i] == 0) {
            sufC[i] = sufC[i + 1]
            sufD[i] = sufC[i + 1] * val[i] + sufD[i + 1]
        } else {
            sufC[i] = -sufC[i + 1]
            sufD[i] = sufD[i + 1]
        }
        i -= 1
    }

    for (_ in 0..q) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let l = Int64.parse(parts[0])
        let r = Int64.parse(parts[1])
        let k = Int64.parse(parts[2])
        let mid = preA[l - 1] * k + preB[l - 1]
        println(sufC[r + 1] * mid + sufD[r + 1])
    }
}
