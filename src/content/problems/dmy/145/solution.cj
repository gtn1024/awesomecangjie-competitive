import std.env.*
import std.convert.*

// 7-segment transition cost from digit d to (d+1)%10.
// popcount(seg[d] XOR seg[(d+1)%10]) using standard 7-segment encoding.
// cost[d] for d=0..9 where index 9 means 9->0.
// Computed: 0->1:4, 1->2:5, 2->3:2, 3->4:3, 4->5:3, 5->6:1,
//           6->7:5, 7->8:4, 8->9:1, 9->0:2. Full cycle sum = 30.

// prefix[r] = cost[0]+...+cost[r-1], r=0..10
let costPrefix = Array<Int64>(11, { _ => 0 })

func initCost() {
    let cost = [4, 5, 2, 3, 3, 1, 5, 4, 1, 2]
    var s: Int64 = 0
    for (i in 0..10) {
        costPrefix[i] = s
        s += Int64(cost[i])
    }
    costPrefix[10] = s
}

// S(k) = sum of first k terms of cost[0],cost[1],... (cycling)
func S(k: Int64): Int64 {
    let cycles = k / 10
    let rem = k % 10
    return cycles * 30 + costPrefix[rem]
}

// f(n) = total toggles from incrementing 0->1->...->n.
// For each position p (weight 10^p), the digit at p flips each time the
// increment carries into it, i.e. count_p = floor(n / 10^p) flips; the
// cost of the m-th flip (m=0..count_p-1) is cost[m mod 10].
func f(n: Int64): Int64 {
    var sum: Int64 = 0
    var pow10: Int64 = 1
    while (pow10 <= n) {
        let count = n / pow10
        sum += S(count)
        if (pow10 <= n / 10) {
            pow10 *= 10
        } else {
            break
        }
    }
    return sum
}

main() {
    initCost()
    let reader = getStdIn()
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let l = Int64.parse(parts[0])
    let r = Int64.parse(parts[1])
    let ans = f(r) - f(l)
    println(ans)
}
