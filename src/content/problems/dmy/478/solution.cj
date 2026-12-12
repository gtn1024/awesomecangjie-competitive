import std.convert.*
import std.env.*

var hval = Array<Int64>(1, { _ => 0 })
var hidx = Array<Int64>(1, { _ => 0 })
var hsize: Int64 = 0

func heapLess(p: Int64, q: Int64): Bool {
    if (hval[p] != hval[q]) {
        return hval[p] < hval[q]
    }
    return hidx[p] < hidx[q]
}

func heapPush(v: Int64, i: Int64) {
    hsize += 1
    hval[hsize] = v
    hidx[hsize] = i
    var p = hsize
    while (p > 1) {
        let q = p / 2
        if (!heapLess(p, q)) {
            break
        }
        let tv = hval[p]
        hval[p] = hval[q]
        hval[q] = tv
        let ti = hidx[p]
        hidx[p] = hidx[q]
        hidx[q] = ti
        p = q
    }
}

func heapPop() {
    hval[1] = hval[hsize]
    hidx[1] = hidx[hsize]
    hsize -= 1
    var p: Int64 = 1
    while (true) {
        var c = 2 * p
        if (c > hsize) {
            break
        }
        if (c + 1 <= hsize && heapLess(c + 1, c)) {
            c += 1
        }
        if (!heapLess(c, p)) {
            break
        }
        let tv = hval[p]
        hval[p] = hval[c]
        hval[c] = tv
        let ti = hidx[p]
        hidx[p] = hidx[c]
        hidx[c] = ti
        p = c
    }
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let nn = n
    hval = Array<Int64>(2 * nn + 5, { _ => 0 })
    hidx = Array<Int64>(2 * nn + 5, { _ => 0 })

    let val = Array<Int64>(nn + 2, { _ => 0 })
    let nxt = Array<Int64>(nn + 2, { _ => 0 })
    let prv = Array<Int64>(nn + 2, { _ => 0 })
    let alive = Array<Bool>(nn + 2, { _ => true })

    for (i in 0..nn) {
        let id = i + 1
        val[id] = a[i]
        nxt[id] = id + 1
        prv[id] = id - 1
        heapPush(a[i], id)
    }
    nxt[nn] = 0

    var done: Int64 = 0
    while (done < nn) {
        var v = hval[1]
        var i = hidx[1]
        while ((!alive[i]) || val[i] != v) {
            heapPop()
            v = hval[1]
            i = hidx[1]
        }
        heapPop()
        alive[i] = false
        let j = nxt[i]
        if (j != 0) {
            val[j] += v
            heapPush(val[j], j)
            prv[j] = prv[i]
        }
        if (prv[i] != 0) {
            nxt[prv[i]] = j
        }
        if (done > 0) {
            print(" ")
        }
        print(i)
        done += 1
    }
    println()
}
