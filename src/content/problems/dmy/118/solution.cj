import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(first[0])
    let m = Int64.parse(first[1])
    let nn = n
    let mm = m

    var grid = Array<Array<Rune>>(nn, { _: Int64 => Array<Rune>(mm, { _: Int64 => r'A' }) })
    for (i in 0..nn) {
        grid[i] = reader.readln().getOrThrow().toRuneArray()
    }

    let Q = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..Q) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let typ = Int64.parse(parts[0])
        let l = Int64.parse(parts[1])
        let r = Int64.parse(parts[2])
        let k = Int64.parse(parts[3])
        if (typ == 1) {
            // 行 l..r 右循环移位 k
            let km = k % mm
            if (km != 0) {
                for (i in (l - 1)..r) {
                    let old = grid[i]
                    var newrow = Array<Rune>(mm, { _: Int64 => r'A' })
                    for (j in 0..mm) {
                        newrow[j] = old[(j + mm - km) % mm]
                    }
                    grid[i] = newrow
                }
            }
        } else {
            // 列 l..r 下循环移位 k
            let kn = k % nn
            if (kn != 0) {
                for (j in (l - 1)..r) {
                    var old = Array<Rune>(nn, { _: Int64 => r'A' })
                    for (t in 0..nn) {
                        old[t] = grid[t][j]
                    }
                    for (i in 0..nn) {
                        grid[i][j] = old[(i + nn - kn) % nn]
                    }
                }
            }
        }
    }

    for (i in 0..nn) {
        for (j in 0..mm) {
            print(grid[i][j])
        }
        println()
    }
}
