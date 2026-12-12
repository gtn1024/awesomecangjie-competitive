import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line[0]
    let q = line[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    for (_ in 0..q) {
        let t = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let x = t[0] - 1
        let y = t[1] - 1
        let tmp = a[x]
        a[x] = a[y]
        a[y] = tmp
        var cnt = 0
        for (j in 0..(n - 1)) {
            if (a[j] > a[j + 1]) {
                cnt += 1
            }
        }
        println(cnt)
    }
}
