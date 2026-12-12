import std.env.*
import std.convert.*

const MOD: Int64 = 998244353

func c2(x: Int64): Int64 {
    if (x < 2) {
        return 0
    }
    return x * (x - 1) / 2
}

func c3(x: Int64): Int64 {
    if (x < 3) {
        return 0
    }
    return x * (x - 1) * (x - 2) / 6
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let head = Array<Int64>(n, { _ => -1 })
    let edgeSize = 2 * (n - 1)
    let to = Array<Int64>(edgeSize, { _ => 0 })
    let next = Array<Int64>(edgeSize, { _ => -1 })
    var edgeCount: Int64 = 0
    for (_ in 0..(n - 1)) {
        let edge = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = edge[0] - 1
        let v = edge[1] - 1

        to[edgeCount] = v
        next[edgeCount] = head[u]
        head[u] = edgeCount
        edgeCount += 1

        to[edgeCount] = u
        next[edgeCount] = head[v]
        head[v] = edgeCount
        edgeCount += 1
    }

    let parent = Array<Int64>(n, { _ => -2 })
    let order = Array<Int64>(n, { _ => 0 })
    let stack = Array<Int64>(n, { _ => 0 })
    parent[0] = -1
    stack[0] = 0
    var top: Int64 = 1
    var orderSize: Int64 = 0
    while (top > 0) {
        top -= 1
        let u = stack[top]
        order[orderSize] = u
        orderSize += 1

        var e = head[u]
        while (e >= 0) {
            let v = to[e]
            if (v != parent[u]) {
                parent[v] = u
                stack[top] = v
                top += 1
            }
            e = next[e]
        }
    }

    let subtreeSize = Array<Int64>(n, { _ => 1 })
    var index = n - 1
    while (index >= 0) {
        let u = order[index]
        let p = parent[u]
        if (p >= 0) {
            subtreeSize[p] += subtreeSize[u]
        }
        index -= 1
    }

    let ones = Array<Int64>(n, { _ => 0 })
    let childEven = Array<Int64>(n, { _ => 0 })
    let childOdd = Array<Int64>(n, { _ => 0 })
    var answer: Int64 = 0
    var mask: Int64 = 1
    var bit: Int64 = 0
    while (bit < 30) {
        var i: Int64 = 0
        while (i < n) {
            if ((a[i] & mask) != 0) {
                ones[i] = 1
            } else {
                ones[i] = 0
            }
            childEven[i] = 0
            childOdd[i] = 0
            i += 1
        }

        index = n - 1
        while (index >= 0) {
            let u = order[index]
            let p = parent[u]
            if (p >= 0) {
                ones[p] += ones[u]
            }
            index -= 1
        }

        var validTriples: Int64 = 0
        index = n - 1
        while (index >= 0) {
            let u = order[index]
            let oneCount = ones[u]
            let zeroCount = subtreeSize[u] - oneCount
            let evenCount = c3(zeroCount) + c2(oneCount) * zeroCount
            let oddCount = c3(oneCount) + oneCount * c2(zeroCount)
            let p = parent[u]

            if (p < 0 || (a[p] & mask) == 0) {
                validTriples += oddCount - childOdd[u]
            } else {
                validTriples += evenCount - childEven[u]
            }

            if (p >= 0) {
                childEven[p] += evenCount
                childOdd[p] += oddCount
            }
            index -= 1
        }

        answer = (answer + (validTriples % MOD) * (mask % MOD)) % MOD
        mask *= 2
        bit += 1
    }

    println(answer)
}
