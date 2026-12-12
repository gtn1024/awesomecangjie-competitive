import std.convert.*
import std.env.*
import std.collection.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    // prefix sum of ones: pre[i] = a_1..a_i 中 1 的个数（1-indexed），pre[0]=0
    let pre = Array<Int64>(n + 1, { _ => 0 })
    var s = 0
    for (i in 0..n) {
        if (a[i] == 1) {
            s = s + 1
        }
        pre[i + 1] = s
    }
    // collect divisors of n
    let divs = ArrayList<Int64>()
    var i = 1
    while (i * i <= n) {
        if (n % i == 0) {
            divs.add(i)
            if (i != n / i) {
                divs.add(n / i)
            }
        }
        i = i + 1
    }
    sort(divs)
    for (k in divs) {
        // groups: g = 0 .. (n/k - 1), range [g*k+1, (g+1)*k]
        // ones in group g = pre[(g+1)*k] - pre[g*k]
        // supports 1 if ones*2 > k
        var cnt = 0
        var g = 0
        let groups = n / k
        while (g < groups) {
            let ones = pre[(g + 1) * k] - pre[g * k]
            if (ones * 2 > k) {
                cnt = cnt + 1
            }
            g = g + 1
        }
        println(cnt)
    }
}
