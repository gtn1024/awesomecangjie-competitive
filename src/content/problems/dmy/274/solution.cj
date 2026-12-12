import std.env.*
import std.convert.*
import std.sort.*
import std.collection.*

let ROTATE_DELTA: Array<Int64> = [3, 0, 0, 1]

// 希尔伯特序：把 (x, y) 映射到 0..4^pow 之间的整数，用于莫队排序降低指针移动次数
func hilbertOrder(x: Int64, y: Int64, pow: Int64, rotate: Int64): Int64 {
    if (pow == 0) {
        return 0
    }
    let hpow = Int64(1) << (pow - 1)
    var seg: Int64 = 0
    if (x < hpow) {
        if (y < hpow) {
            seg = 0
        } else {
            seg = 3
        }
    } else {
        if (y < hpow) {
            seg = 1
        } else {
            seg = 2
        }
    }
    seg = (seg + rotate) & 3
    let nx = x & (hpow - 1)
    let ny = y & (hpow - 1)
    let nrot = (rotate + ROTATE_DELTA[seg]) & 3
    let subSquareSize = Int64(1) << (2 * pow - 2)
    let ans = seg * subSquareSize
    let add = hilbertOrder(nx, ny, pow - 1, nrot)
    return ans + add
}

// 把下标 i 的元素加入窗口：新形成的「好对」= 与它掩码恰好差一个质因子的现存元素数
func addElem(i: Int64, gv: Array<Int64>, subs: Array<Array<Int64>>, c: Array<Int64>, up2: Array<Int64>, curAns: Int64): Int64 {
    let g = gv[i]
    var ans = curAns + up2[g]
    let ss = subs[i]
    for (k in ss) {
        ans += c[k]
    }
    for (k in ss) {
        up2[k] += 1
    }
    c[g] += 1
    return ans
}

// 从窗口移除下标 i 的元素（addElem 的逆操作）
func removeElem(i: Int64, gv: Array<Int64>, subs: Array<Array<Int64>>, c: Array<Int64>, up2: Array<Int64>, curAns: Int64): Int64 {
    let g = gv[i]
    var ans = curAns - up2[g]
    let ss = subs[i]
    for (k in ss) {
        ans -= c[k]
    }
    c[g] -= 1
    for (k in ss) {
        up2[k] -= 1
    }
    return ans
}

main() {
    let reader = getStdIn()
    let nq = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nq[0]
    let q = nq[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    var maxA: Int64 = 0
    var i: Int64 = 0
    while (i < n) {
        if (a[i] > maxA) {
            maxA = a[i]
        }
        i += 1
    }

    // 线性筛最小质因子
    let spf = Array<Int64>(maxA + 1, { _ => 0 })
    var pi: Int64 = 2
    while (pi <= maxA) {
        if (spf[pi] == 0) {
            var j = pi
            while (j <= maxA) {
                if (spf[j] == 0) {
                    spf[j] = pi
                }
                j += pi
            }
        }
        pi += 1
    }

    // gv[i] = a_i 的平方自由核（出现奇数次幂的质因子之积）；subs[i] = gv[i] 去掉一个质因子后的各值
    let gv = Array<Int64>(n, { _ => 0 })
    let subs = Array<Array<Int64>>(n, { _ => Array<Int64>(0, { _ => 0 }) })
    i = 0
    while (i < n) {
        var x = a[i]
        var g: Int64 = 1
        while (x > 1) {
            let p = spf[x]
            var cnt: Int64 = 0
            while (x % p == 0) {
                x = x / p
                cnt += 1
            }
            if (cnt % 2 == 1) {
                g = g * p
            }
        }
        gv[i] = g
        var y = g
        let arr = ArrayList<Int64>()
        while (y > 1) {
            let p = spf[y]
            arr.add(g / p)
            while (y % p == 0) {
                y = y / p
            }
        }
        subs[i] = arr.toArray()
        i += 1
    }

    let ql = Array<Int64>(q, { _ => 0 })
    let qr = Array<Int64>(q, { _ => 0 })
    i = 0
    while (i < q) {
        let lr = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        ql[i] = lr[0] - 1
        qr[i] = lr[1] - 1
        i += 1
    }

    let keys = Array<Int64>(q, { _ => 0 })
    let order = Array<Int64>(q, { _ => 0 })
    i = 0
    while (i < q) {
        keys[i] = hilbertOrder(ql[i], qr[i], 17, 0)
        order[i] = i
        i += 1
    }
    sort(order, key: { qi: Int64 => keys[qi] })

    let c = Array<Int64>(maxA + 1, { _ => 0 })
    let up2 = Array<Int64>(maxA + 1, { _ => 0 })
    let out = Array<Int64>(q, { _ => 0 })
    var curL: Int64 = 0
    var curR: Int64 = -1
    var curAns: Int64 = 0
    for (qi in order) {
        let l = ql[qi]
        let r = qr[qi]
        while (curL > l) {
            curL -= 1
            curAns = addElem(curL, gv, subs, c, up2, curAns)
        }
        while (curR < r) {
            curR += 1
            curAns = addElem(curR, gv, subs, c, up2, curAns)
        }
        while (curL < l) {
            curAns = removeElem(curL, gv, subs, c, up2, curAns)
            curL += 1
        }
        while (curR > r) {
            curAns = removeElem(curR, gv, subs, c, up2, curAns)
            curR -= 1
        }
        out[qi] = curAns
    }

    i = 0
    while (i < q) {
        println(out[i])
        i += 1
    }
}
