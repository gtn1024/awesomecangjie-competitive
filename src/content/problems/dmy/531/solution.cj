import std.env.*
import std.convert.*

main() {
    let stdin = getStdIn()
    let first = stdin.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let h = first[0]
    let w = first[1]
    let rc = stdin.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let r = rc[0] - 1
    let c = rc[1] - 1
    let grid = Array<Array<Bool>>(h, { _ => Array<Bool>(w, { _ => true }) })
    for (i in 0..h) {
        let line = stdin.readln().getOrThrow().toRuneArray()
        let row = grid[i]
        for (j in 0..w) {
            row[j] = line[j] != r'#'
        }
    }
    let s = stdin.readln().getOrThrow()
    let visited = Array<Bool>(h * w, { _ => false })
    var x = r
    var y = c
    var ans: Int64 = 1
    visited[x * w + y] = true
    for (ch in s.runes()) {
        var nx = x
        var ny = y
        if (ch == r'U') {
            nx = x - 1
        } else if (ch == r'D') {
            nx = x + 1
        } else if (ch == r'L') {
            ny = y - 1
        } else if (ch == r'R') {
            ny = y + 1
        }
        if (nx >= 0 && nx < h && ny >= 0 && ny < w && grid[nx][ny]) {
            x = nx
            y = ny
            let idx = x * w + y
            if (!visited[idx]) {
                visited[idx] = true
                ans += 1
            }
        }
    }
    println(ans)
}
