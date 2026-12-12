import std.env.*
import std.collection.*
import std.sort.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) { gpos += 1 }
    var x: Int64 = 0
    while (gpos < gdata.size && Int64(gdata[gpos]) > 32) {
        x = x * 10 + Int64(gdata[gpos]) - 48
        gpos += 1
    }
    return x
}

func addEv(diff: HashMap<Int64, Int64>, c0: Int64, v: Int64, limit: Int64): Unit {
    var c = c0
    if (c < 1) {
        c = 1
    }
    if (c > limit) {
        return
    }
    if (diff.contains(c)) {
        diff[c] = diff[c] + v
    } else {
        diff[c] = v
    }
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let m = nextInt()
    let d = nextInt()
    let limit = m - d

    // f(x) = S(x) + S(x+d) - 2*B(x)，对 x 做差分事件扫描
    let diff = HashMap<Int64, Int64>()
    for (_ in 0..n) {
        let l = nextInt()
        let r = nextInt()
        let w = nextInt()
        // S(x)：x 落入 [l, r]
        addEv(diff, l, w, limit)
        addEv(diff, r + 1, -w, limit)
        // S(x+d)：x+d 落入 [l, r]，即 x 落入 [l-d, r-d]
        addEv(diff, l - d, w, limit)
        addEv(diff, r + 1 - d, -w, limit)
        // B(x)：x 与 x+d 都落入 [l, r]，即 x 落入 [l, r-d]
        if (r - d >= l) {
            addEv(diff, l, -2 * w, limit)
            addEv(diff, r - d + 1, 2 * w, limit)
        }
    }

    let keys = diff.keys().toArray()
    sort(keys)

    var best: Int64 = -1
    var cnt: Int64 = 0
    var cur: Int64 = 1
    var val: Int64 = 0
    for (c in keys) {
        if (c > cur) {
            let len = c - cur
            if (val > best) {
                best = val
                cnt = len
            } else if (val == best) {
                cnt += len
            }
        }
        val += diff[c]
        cur = c
    }
    let tail = limit - cur + 1
    if (tail > 0) {
        if (val > best) {
            best = val
            cnt = tail
        } else if (val == best) {
            cnt += tail
        }
    }
    println("${best} ${cnt}")
}
