import std.env.*
import std.collection.*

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

// 在升序 ArrayList 中找第一个 >= x 的下标
func lowerBoundList(a: ArrayList<Int64>, x: Int64): Int64 {
    var lo: Int64 = 0
    var hi: Int64 = a.size
    while (lo < hi) {
        let mid = (lo + hi) / 2
        if (a[mid] < x) {
            lo = mid + 1
        } else {
            hi = mid
        }
    }
    return lo
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let pos = ArrayList<ArrayList<Int64>>(n + 1)
    for (i in 0..=n) {
        pos.add(ArrayList<Int64>())
    }
    for (i in 1..=n) {
        let v = nextInt()
        pos[v].add(i)
    }
    let q = nextInt()
    for (_ in 0..q) {
        let l = nextInt()
        let r = nextInt()
        let x = nextInt()
        let a = pos[x]
        let cnt = lowerBoundList(a, r + 1) - lowerBoundList(a, l)
        println(cnt)
    }
}
