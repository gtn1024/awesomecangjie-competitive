import std.collection.*
import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let line0 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = line0[0]
    let m = line0[1]
    let diff = ArrayList<ArrayList<Int64>>(n, { _ => ArrayList<Int64>(m + 1, { _ => 0 }) })
    for (x in 0..n) {
        let s = reader.readln().getOrThrow().toRuneArray()
        for (y in 0..m) {
            if (s[y] == r'@') {
                for (dx in -3..4) {
                    let nx = x + dx
                    if (nx < 0 || nx >= n) {
                        continue
                    }
                    let d = if (dx < 0) { -dx } else { dx }
                    var l = y - (3 - d)
                    var r = y + (3 - d)
                    if (l < 0) {
                        l = 0
                    }
                    if (r >= m) {
                        r = m - 1
                    }
                    if (l <= r) {
                        diff[nx][l] = diff[nx][l] + 1
                        diff[nx][r + 1] = diff[nx][r + 1] - 1
                    }
                }
            }
        }
    }
    for (x in 0..n) {
        var cur: Int64 = 0
        for (y in 0..m) {
            cur = cur + diff[x][y]
            if (y < m) {
                if (y > 0) {
                    print(" ")
                }
                print(cur)
            }
        }
        println()
    }
}
