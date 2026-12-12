import std.convert.*
import std.env.*

const MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let nn = n
    let size = nn + 1
    var cur = Array<Array<Int64>>(size, { _ => Array<Int64>(size, { _ => 0 }) })
    var nxt = Array<Array<Int64>>(size, { _ => Array<Int64>(size, { _ => 0 }) })
    cur[0][0] = 1
    for (i in 0..nn) {
        for (x in 0..size) {
            for (y in 0..size) {
                nxt[x][y] = 0
            }
        }
        let zero = s[i] == UInt8(48)
        for (x in 0..size) {
            for (y in 0..size) {
                let v = cur[x][y]
                if (v == 0) {
                    continue
                }
                // 1. 单元素集合
                nxt[x][y] = (nxt[x][y] + v) % MOD
                // 2. 内部元素
                nxt[x][y] = (nxt[x][y] + (x + y) % MOD * v % MOD) % MOD
                // 3. 新集合起点
                if (zero) {
                    if (x < nn) {
                        nxt[x + 1][y] = (nxt[x + 1][y] + v) % MOD
                    }
                    // 4. 某开放集合的终点
                    if (x > 0) {
                        nxt[x - 1][y] = (nxt[x - 1][y] + x % MOD * v % MOD) % MOD
                    }
                } else {
                    if (y < nn) {
                        nxt[x][y + 1] = (nxt[x][y + 1] + v) % MOD
                    }
                    if (y > 0) {
                        nxt[x][y - 1] = (nxt[x][y - 1] + y % MOD * v % MOD) % MOD
                    }
                }
            }
        }
        let tmp = cur
        cur = nxt
        nxt = tmp
    }
    println(cur[0][0])
}
