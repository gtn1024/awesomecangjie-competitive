import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var mx: Int64 = 0
    for (i in 0..n) {
        if (a[i] > mx) {
            mx = a[i]
        }
    }
    let vis = Array<Bool>(n, { _ => false })
    let que = Array<Int64>(n, { _ => 0 })
    var head: Int64 = 0
    var tail: Int64 = 0
    for (i in 0..n) {
        if (a[i] == mx) {
            vis[i] = true
            que[tail] = i
            tail += 1
        }
    }
    while (head < tail) {
        let x = que[head]
        head += 1
        if (x > 0 && !vis[x - 1] && a[x - 1] <= a[x]) {
            vis[x - 1] = true
            que[tail] = x - 1
            tail += 1
        }
        if (x + 1 < n && !vis[x + 1] && a[x + 1] <= a[x]) {
            vis[x + 1] = true
            que[tail] = x + 1
            tail += 1
        }
    }
    var ans: Int64 = 0
    for (i in 0..n) {
        if (vis[i]) {
            ans += 1
        }
    }
    println(ans)
}
