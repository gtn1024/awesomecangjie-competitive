import std.env.*
import std.convert.*
const MAXV = 5000000

var sumBit = Array<Int64>(MAXV + 1, { _ => 0 })
var cntBit = Array<Int64>(MAXV + 1, { _ => 0 })

func bitAdd(bit: Array<Int64>, pos: Int64, delta: Int64) {
    var i = pos
    while (i <= MAXV) {
        bit[i] += delta
        i += i & (-i)
    }
}

func bitSum(bit: Array<Int64>, pos: Int64): Int64 {
    var s: Int64 = 0
    var i = pos
    while (i > 0) {
        s += bit[i]
        i -= i & (-i)
    }
    return s
}

// 最大的 pos，使得 sumBit 前缀和 <= x（0 <= pos <= MAXV）
func findPos(x: Int64): Int64 {
    var pos: Int64 = 0
    var acc: Int64 = 0
    var t: Int64 = 4194304
    while (t > 0) {
        let np = pos + t
        if (np <= MAXV && acc + sumBit[np] <= x) {
            pos = np
            acc += sumBit[np]
        }
        t >>= 1
    }
    return pos
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    for (i in 0..n) {
        let v = a[i]
        bitAdd(sumBit, v, v)
        bitAdd(cntBit, v, 1)
    }
    let q = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..q) {
        let toks = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let op = Int64.parse(toks[0])
        if (op == 1) {
            let x = Int64.parse(toks[1])
            let y = Int64.parse(toks[2])
            let old = a[x - 1]
            a[x - 1] = y
            bitAdd(sumBit, old, -old)
            bitAdd(sumBit, y, y)
            bitAdd(cntBit, old, -1)
            bitAdd(cntBit, y, 1)
        } else if (op == 2) {
            let v = Int64.parse(toks[1])
            if (v <= 0) {
                println(0)
            } else {
                let total = bitSum(sumBit, MAXV)
                if (total < v) {
                    println(-1)
                } else {
                    let qpos = findPos(total - v)
                    let p = qpos + 1
                    let sumAfterP = total - bitSum(sumBit, p)
                    let cntAfterP = bitSum(cntBit, MAXV) - bitSum(cntBit, p)
                    let need = v - sumAfterP
                    let take = (need + p - 1) / p
                    println(cntAfterP + take)
                }
            }
        } else {
            let v = Int64.parse(toks[1])
            if (v <= 0) {
                println(0)
            } else {
                let qpos = findPos(v)
                var ans = bitSum(cntBit, qpos)
                if (qpos < MAXV) {
                    let rem = v - bitSum(sumBit, qpos)
                    let atNext = bitSum(cntBit, qpos + 1) - bitSum(cntBit, qpos)
                    let extra = if (rem / (qpos + 1) < atNext) { rem / (qpos + 1) } else { atNext }
                    ans += extra
                }
                println(ans)
            }
        }
    }
}
