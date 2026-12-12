import std.convert.*
import std.collection.*
import std.env.*

// 枚举操作目标字符 c，另两字符记为 X、Y。
// 操作把区间 [l,r] 全部改成 c 后，要让 A/B/C 各 n 次。
// 由于字符总数恒为 3n，等价于：区间内 X 的个数恰好为 px=cntX-n、
// 区间内 Y 的个数恰好为 py=cntY-n（此时区间内 c 个数自动使 c 总数=n）。
// 用前缀和 preX/preY，对每个 r 找 l-1 使 preX[l-1]=preX[r]-px 且 preY[l-1]=preY[r]-py。
func countForTarget(bytes: Array<UInt8>, n: Int64, charX: UInt8, charY: UInt8, cntX: Int64, cntY: Int64, map: HashMap<Int64, Int64>): Int64 {
    let px = cntX - n
    let py = cntY - n
    if (px < 0 || py < 0) {
        return 0
    }
    map.clear()
    // 编码：(preX,preY) -> preX * BASE + preY，BASE 取足够大保证单射
    let BASE: Int64 = 900001
    // l-1=0 时 (preX,preY)=(0,0)
    map[0] = Int64(1)
    var preX: Int64 = 0
    var preY: Int64 = 0
    var total: Int64 = 0
    for (i in 0..bytes.size) {
        let ch = bytes[i]
        if (ch == charX) {
            preX = preX + 1
        } else if (ch == charY) {
            preY = preY + 1
        }
        // 需要的 l-1 对应前缀和
        let needKey = (preX - px) * BASE + (preY - py)
        let v = map.get(needKey)
        match (v) {
            case Some(c) => total = total + c
            case None => ()
        }
        // 当前位置作为新的 l-1 候选
        let curKey = preX * BASE + preY
        let p = map.get(curKey)
        match (p) {
            case Some(c2) => map[curKey] = c2 + Int64(1)
            case None => map[curKey] = Int64(1)
        }
    }
    return total
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let m = s.size
    let bytes = Array<UInt8>(m, { i: Int64 => s[i] })

    var cntA: Int64 = 0
    var cntB: Int64 = 0
    var cntC: Int64 = 0
    for (i in 0..m) {
        let ch = bytes[i]
        if (ch == b'A') {
            cntA = cntA + 1
        } else if (ch == b'B') {
            cntB = cntB + 1
        } else {
            cntC = cntC + 1
        }
    }

    let map = HashMap<Int64, Int64>()
    var ans: Int64 = 0
    // c=A, X=B, Y=C
    ans = ans + countForTarget(bytes, n, b'B', b'C', cntB, cntC, map)
    // c=B, X=A, Y=C
    ans = ans + countForTarget(bytes, n, b'A', b'C', cntA, cntC, map)
    // c=C, X=A, Y=B
    ans = ans + countForTarget(bytes, n, b'A', b'B', cntA, cntB, map)

    println(ans)
}
