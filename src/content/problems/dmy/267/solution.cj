import std.convert.*
import std.env.*
import std.console.*

func solve() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(first[0])
    let m = Int64.parse(first[1])
    let nn = n
    let mm = m

    var grid = Array<Array<Rune>>(nn, { _: Int64 => Array<Rune>(mm, { _: Int64 => r'.' }) })
    for (i in 0..nn) {
        grid[i] = reader.readln().getOrThrow().toRuneArray()
    }

    // 状态 (r, c, k)：k=0 手中无蛙；k=1 手中有蛙；k=2+d 刚向方向 d 投掷，必须踏入大树
    let cells = nn * mm
    let total = cells * 6
    var dist = Array<Int32>(total, { _ => Int32(-1) })
    var q = Array<Int32>(total, { _ => Int32(0) })
    var head: Int64 = 0
    var tail: Int64 = 1
    dist[0] = Int32(0)
    q[0] = Int32(0)

    let dr = [1, -1, 0, 0]
    let dc = [0, 0, 1, -1]

    while (head < tail) {
        let id = Int64(q[head])
        head += 1
        let d = Int64(dist[id])
        let k = id % 6
        let pos = id / 6
        let r = pos / mm
        let c = pos % mm
        if (r == nn - 1 && c == mm - 1) {
            println(d)
            return
        }
        if (k == 0) {
            // 拾取青蛙（仅一次，手中无蛙时最优）
            if (grid[r][c] == r'F') {
                let nid = id + 1
                if (dist[nid] < Int32(0)) {
                    dist[nid] = Int32(d + 1)
                    q[tail] = Int32(nid)
                    tail += 1
                }
            }
            // 普通移动
            for (i in 0..4) {
                let nr = r + dr[i]
                let nc = c + dc[i]
                if (nr >= 0 && nr < nn && nc >= 0 && nc < mm && grid[nr][nc] != r'#') {
                    let nid = (nr * mm + nc) * 6
                    if (dist[nid] < Int32(0)) {
                        dist[nid] = Int32(d + 1)
                        q[tail] = Int32(nid)
                        tail += 1
                    }
                }
            }
        } else if (k == 1) {
            for (i in 0..4) {
                let nr = r + dr[i]
                let nc = c + dc[i]
                if (nr >= 0 && nr < nn && nc >= 0 && nc < mm) {
                    if (grid[nr][nc] != r'#') {
                        let nid = (nr * mm + nc) * 6 + 1
                        if (dist[nid] < Int32(0)) {
                            dist[nid] = Int32(d + 1)
                            q[tail] = Int32(nid)
                            tail += 1
                        }
                    } else {
                        // 投掷：手变空，进入「必须踏入」状态
                        let nid = id + 1 + i
                        if (dist[nid] < Int32(0)) {
                            dist[nid] = Int32(d + 1)
                            q[tail] = Int32(nid)
                            tail += 1
                        }
                    }
                }
            }
        } else {
            // 投掷后必须踏入被摧毁的大树，之后手空
            let di = k - 2
            let nr = r + dr[di]
            let nc = c + dc[di]
            let nid = (nr * mm + nc) * 6
            if (dist[nid] < Int32(0)) {
                dist[nid] = Int32(d + 1)
                q[tail] = Int32(nid)
                tail += 1
            }
        }
    }
}

main() {
    solve()
}
