import std.convert.*
import std.env.*

func countValidY(b: Array<Int64>, m: Int64, need: Int64): Int64 {
    let half = m / 2
    if (half * (m - half) < need) {
        return 0
    }

    var left = Int64(1)
    var right = half
    while (left < right) {
        let mid = (left + right) >> 1
        if (mid * (m - mid) >= need) {
            right = mid
        } else {
            left = mid + 1
        }
    }
    return b[m - left] - b[left - 1]
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    let v = first[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    var answer = Int64(0)
    var p = Int64(1)
    while (p < n) {
        let pairCount = p * (n - p)
        let need = (v - 1) / pairCount + 1
        let xCount = a[p] - a[p - 1]
        answer += xCount * countValidY(b, m, need)
        p += 1
    }

    println(answer)
}
