import std.env.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) {
        gpos += 1
    }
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
    let sumEven = Array<Int64>(n + 1, { _ => 0 })
    let sumOdd = Array<Int64>(n + 1, { _ => 0 })
    let chainOf = Array<Int64>(n + 1, { _ => 0 })
    var total: Int64 = 0
    for (i in 1..=n) {
        let t = nextInt()
        let v = nextInt()
        if (t == 1) {
            chainOf[i] = i
            sumEven[i] = v
            total += v
        } else {
            let c = chainOf[v]
            chainOf[i] = c
            let tmp = sumEven[c]
            sumEven[c] = sumOdd[c]
            sumOdd[c] = tmp
            total = total - tmp + sumEven[c]
        }
        println(total)
    }
}
