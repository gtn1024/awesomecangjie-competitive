import std.convert.*
import std.env.*

func digitSum(s: String): Int64 {
    var sum: Int64 = 0
    for (ch in s) {
        sum += Int64(ch) - 48
    }
    sum
}

func mutate(x: Int64, m: Int64): Int64 {
    var v = x
    var s: Int64 = 0
    while (v > 0) {
        s += v % 10
        v /= 10
    }
    s + m
}

main() {
    let reader = getStdIn()
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let m = Int64.parse(parts[1])
    let k = Int64.parse(parts[2])
    let first = Array<Int64>(2000010, { _ => -1 })
    var x = digitSum(parts[0]) + m
    var steps: Int64 = 1
    first[x] = 1
    while (steps < k) {
        x = mutate(x, m)
        steps += 1
        if (first[x] != -1) {
            let len = steps - first[x]
            let rem = (k - steps) % len
            for (_ in 0..rem) {
                x = mutate(x, m)
            }
            break
        }
        first[x] = steps
    }
    println(x)
}
