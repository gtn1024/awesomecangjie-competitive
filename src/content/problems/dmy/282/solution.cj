import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let v = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let L = v[0]
    let R = v[1]
    let nn = R + 1
    let isPrime = Array<Bool>(nn, { _ => true })
    isPrime[0] = false
    if (R >= 1) {
        isPrime[1] = false
    }
    var i: Int64 = 2
    while (i <= R) {
        if (isPrime[i]) {
            var j: Int64 = i * i
            while (j <= R) {
                isPrime[j] = false
                j += i
            }
        }
        i += 1
    }
    var sum: Int64 = 0
    var k: Int64 = L
    while (k <= R) {
        if (isPrime[k]) {
            sum += k
        }
        k += 1
    }
    println(sum)
}
