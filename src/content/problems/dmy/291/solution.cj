import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let t = reader.readln().getOrThrow()

    // 36 nodes: 0-9 digits, 10-35 letters a-z
    let INF = Int64(1000000)
    var dist = Array<Array<Int64>>(36, { _ => Array<Int64>(36, { _ => INF }) })
    for (i in 0..36) {
        dist[i][i] = 0
    }
    // op1: digit d <-> letter (a+d), 0 cost
    for (d in 0..10) {
        dist[d][10 + d] = 0
        dist[10 + d][d] = 0
    }
    // op2: digit ring i <-> (i+1)%10, cost 1
    for (i in 0..10) {
        let b = (i + 1) % 10
        if (dist[i][b] > 1) {
            dist[i][b] = 1
            dist[b][i] = 1
        }
    }
    // op2: letter ring (10+i) <-> (10+(i+1)%26), cost 1
    for (i in 0..26) {
        let a = 10 + i
        let b = 10 + (i + 1) % 26
        if (dist[a][b] > 1) {
            dist[a][b] = 1
            dist[b][a] = 1
        }
    }
    // Floyd
    for (k in 0..36) {
        for (i in 0..36) {
            let dik = dist[i][k]
            if (dik >= INF) {
                continue
            }
            for (j in 0..36) {
                let nd = dik + dist[k][j]
                if (nd < dist[i][j]) {
                    dist[i][j] = nd
                }
            }
        }
    }

    var ans = Int64(0)
    var i = Int64(0)
    while (i < n) {
        let cs = Int64(s[i])
        let ct = Int64(t[i])
        var ns = Int64(0)
        if (cs >= 97) {
            ns = cs - 97 + 10
        } else {
            ns = cs - 48
        }
        var nt = Int64(0)
        if (ct >= 97) {
            nt = ct - 97 + 10
        } else {
            nt = ct - 48
        }
        ans += dist[ns][nt]
        i = i + 1
    }
    println(ans)
}
