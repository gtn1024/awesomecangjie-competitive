import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let grid = Array<String>(n, { _ => "" })
    var t = Int64(0)
    while (t < n) {
        grid[t] = reader.readln().getOrThrow()
        t++
    }
    let nn = n * n
    let visited = Array<UInt8>(nn, { _ => UInt8(0) })
    let ans = Array<Int32>(nn, { _ => Int32(0) })
    let queue = Array<Int32>(nn, { _ => Int32(0) })
    var i = Int64(0)
    while (i < n) {
        var j = Int64(0)
        while (j < n) {
            let start = i * n + j
            if (visited[start] != UInt8(0)) {
                j++
                continue
            }
            let ch: UInt8 = grid[i][j]
            var head = Int64(0)
            var tail = Int64(0)
            queue[tail] = Int32(start)
            tail++
            visited[start] = UInt8(1)
            var peri = Int64(0)
            while (head < tail) {
                let cur = Int64(queue[head])
                head++
                let ci = cur / n
                let cj = cur % n
                // up
                if (ci > 0) {
                    let ni = ci - 1
                    let nb = ni * n + cj
                    if (grid[ni][cj] != ch) {
                        peri++
                    } else if (visited[nb] == UInt8(0)) {
                        visited[nb] = UInt8(1)
                        queue[tail] = Int32(nb)
                        tail++
                    }
                } else {
                    peri++
                }
                // down
                if (ci < n - 1) {
                    let ni = ci + 1
                    let nb = ni * n + cj
                    if (grid[ni][cj] != ch) {
                        peri++
                    } else if (visited[nb] == UInt8(0)) {
                        visited[nb] = UInt8(1)
                        queue[tail] = Int32(nb)
                        tail++
                    }
                } else {
                    peri++
                }
                // left
                if (cj > 0) {
                    let nj = cj - 1
                    let nb = ci * n + nj
                    if (grid[ci][nj] != ch) {
                        peri++
                    } else if (visited[nb] == UInt8(0)) {
                        visited[nb] = UInt8(1)
                        queue[tail] = Int32(nb)
                        tail++
                    }
                } else {
                    peri++
                }
                // right
                if (cj < n - 1) {
                    let nj = cj + 1
                    let nb = ci * n + nj
                    if (grid[ci][nj] != ch) {
                        peri++
                    } else if (visited[nb] == UInt8(0)) {
                        visited[nb] = UInt8(1)
                        queue[tail] = Int32(nb)
                        tail++
                    }
                } else {
                    peri++
                }
            }
            var k = Int64(0)
            while (k < tail) {
                ans[Int64(queue[k])] = Int32(peri)
                k++
            }
            j++
        }
        i++
    }
    var ii = Int64(0)
    while (ii < n) {
        var jj = Int64(0)
        while (jj < n) {
            if (jj > 0) {
                print(" ")
            }
            print(ans[ii * n + jj])
            jj++
        }
        println()
        ii++
    }
}
