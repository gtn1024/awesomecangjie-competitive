import std.env.*
import std.convert.*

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

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let q = nextInt()
    let m = n / 2
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) { gpos += 1 }
    var B = Array<Byte>(m, { _ => 0 })
    var C = Array<Byte>(m, { _ => 0 })
    for (i in 0..m) {
        B[i] = gdata[gpos]
        gpos += 1
        C[i] = gdata[gpos]
        gpos += 1
    }
    var boff: Int64 = 0
    var coff: Int64 = 0
    let out = StringBuilder()
    for (_ in 0..q) {
        let t = nextInt()
        let x = nextInt()
        if (t == 1) {
            let xx = x % n
            if (xx % 2 == 0) {
                let k = (xx / 2) % m
                boff = (boff + k) % m
                coff = (coff + k) % m
            } else {
                let nb = (coff + (xx + 1) / 2) % m
                let nc = (boff + (xx - 1) / 2) % m
                boff = nb
                coff = nc
                let tmp = B
                B = C
                C = tmp
            }
        } else if (t == 2) {
            boff = (boff + x) % m
        } else if (t == 3) {
            coff = (coff + x) % m
        } else {
            if (x % 2 == 1) {
                let p = ((x - 1) / 2 - boff + m) % m
                out.append(Rune(B[p]))
                out.append("\n")
            } else {
                let p = ((x - 2) / 2 - coff + m) % m
                out.append(Rune(C[p]))
                out.append("\n")
            }
        }
    }
    println(out.toString())
}
