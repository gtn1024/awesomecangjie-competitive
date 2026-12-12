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

// x >= 1，返回最高位 1 的索引
func msb(x: Int64): Int64 {
    var n: Int64 = 0
    var xx = x
    if (xx >= 1152921504606846976) {
        xx = xx >> 60
        n += 60
    }
    if (xx >= 1073741824) {
        xx = xx >> 30
        n += 30
    }
    if (xx >= 32768) {
        xx = xx >> 15
        n += 15
    }
    if (xx >= 256) {
        xx = xx >> 8
        n += 8
    }
    if (xx >= 16) {
        xx = xx >> 4
        n += 4
    }
    if (xx >= 4) {
        xx = xx >> 2
        n += 2
    }
    if (xx >= 2) {
        xx = xx >> 1
        n += 1
    }
    return n
}

// x >= 1，返回最低位 1 的索引
func ctz(x: Int64): Int64 {
    var n: Int64 = 0
    var xx = x
    if ((xx & 4294967295) == 0) {
        xx = xx >> 32
        n += 32
    }
    if ((xx & 65535) == 0) {
        xx = xx >> 16
        n += 16
    }
    if ((xx & 255) == 0) {
        xx = xx >> 8
        n += 8
    }
    if ((xx & 15) == 0) {
        xx = xx >> 4
        n += 4
    }
    if ((xx & 3) == 0) {
        xx = xx >> 2
        n += 2
    }
    if ((xx & 1) == 0) {
        xx = xx >> 1
        n += 1
    }
    return n
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let m = nextInt()
    let a = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        a[i] = nextInt()
    }

    // B 的第 j 位为 1 表示候选 j（把 m 的第 j 位改成 0、低位全置 1）被某个 a_i 破坏
    var sawM = false
    var B: Int64 = 0
    for (i in 0..n) {
        let ai = a[i]
        var d: Int64 = 0
        if (ai == m) {
            sawM = true
            d = -1
        } else {
            d = msb(ai ^ m)
        }
        let c = ctz(ai + 1)
        if (c >= d) {
            var lo: Int64 = 0
            if (d >= 0) {
                lo = (Int64(1) << d) - 1
            }
            B |= m & (((Int64(1) << (c + 1)) - 1) - lo)
        }
    }

    var answer: Int64 = -1
    if (!sawM) {
        answer = m
    } else {
        var j: Int64 = 0
        while (j < 60) {
            if (((m >> j) & 1) == 1) {
                // 候选：高位与 m 相同，第 j 位为 0，低 j 位全 1
                let t = ((m >> (j + 1)) << (j + 1)) | ((Int64(1) << j) - 1)
                if (t >= 1 && ((B >> j) & 1) == 0) {
                    answer = t
                    break
                }
            }
            j += 1
        }
    }

    if (answer >= 1) {
        println("Yes")
        println(answer)
    } else {
        println("No")
    }
}
