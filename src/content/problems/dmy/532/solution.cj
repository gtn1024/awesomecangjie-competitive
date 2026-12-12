import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let q = head[1]
    let sz = n + 1
    let left = Array<Int64>(sz, { _ => 0 })
    let right = Array<Int64>(sz, { _ => 0 })
    var ans: Int64 = 0
    for (_ in 0..q) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        if (parts.size == 1) {
            println(ans)
        } else {
            let op = Int64.parse(parts[0])
            let x = Int64.parse(parts[1])
            let t = Int64.parse(parts[2])
            let a = Int64.parse(parts[3])
            let l0 = left[x]
            let r0 = right[x]
            if (l0 < r0) {
                ans -= l0
            } else {
                ans -= r0
            }
            if (op == 1) {
                if (t == 1) {
                    left[x] = l0 + a
                } else {
                    right[x] = r0 + a
                }
            } else {
                if (t == 1) {
                    if (l0 > a) {
                        left[x] = l0 - a
                    } else {
                        left[x] = 0
                    }
                } else {
                    if (r0 > a) {
                        right[x] = r0 - a
                    } else {
                        right[x] = 0
                    }
                }
            }
            let l1 = left[x]
            let r1 = right[x]
            if (l1 < r1) {
                ans += l1
            } else {
                ans += r1
            }
        }
    }
}
