import std.env.*
import std.convert.*

let MOD: Int64 = 1000000007

func power(base0: Int64, exponent0: Int64): Int64 {
    var base = base0
    var exponent = exponent0
    var result: Int64 = 1
    while (exponent > 0) {
        if (exponent % 2 == 1) {
            result = result * base % MOD
        }
        base = base * base % MOD
        exponent /= 2
    }
    return result
}

main() {
    let reader = getStdIn()
    let input = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = input[0]
    let k = input[1]

    let head = Array<Int64>(n + 1, { _ => -1 })
    let to = Array<Int64>(2 * n, { _ => 0 })
    let next = Array<Int64>(2 * n, { _ => 0 })
    var edgeCount: Int64 = 0
    for (_ in 1..n) {
        let edge = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = edge[0]
        let v = edge[1]
        to[edgeCount] = v
        next[edgeCount] = head[u]
        head[u] = edgeCount
        edgeCount += 1
        to[edgeCount] = u
        next[edgeCount] = head[v]
        head[v] = edgeCount
        edgeCount += 1
    }

    let parent = Array<Int64>(n + 1, { _ => 0 })
    let stack = Array<Int64>(n, { _ => 0 })
    let order = Array<Int64>(n, { _ => 0 })
    parent[1] = -1
    stack[0] = 1
    var stackSize: Int64 = 1
    var orderSize: Int64 = 0
    while (stackSize > 0) {
        stackSize -= 1
        let u = stack[stackSize]
        order[orderSize] = u
        orderSize += 1
        var edge = head[u]
        while (edge != -1) {
            let v = to[edge]
            if (v != parent[u]) {
                parent[v] = u
                stack[stackSize] = v
                stackSize += 1
            }
            edge = next[edge]
        }
    }

    let inverseK = power(k, MOD - 2)
    let vertexWeight = inverseK
    let boundaryWeight = (k - 1) * inverseK % MOD
    let even = Array<Int64>(n + 1, { _ => 0 })
    let odd = Array<Int64>(n + 1, { _ => 0 })
    var connectedOddSum: Int64 = 0

    var i = orderSize - 1
    while (i >= 0) {
        let u = order[i]
        var currentEven: Int64 = 0
        var currentOdd = vertexWeight
        var edge = head[u]
        while (edge != -1) {
            let v = to[edge]
            if (v != parent[u]) {
                let factorEven = (boundaryWeight + even[v]) % MOD
                let factorOdd = odd[v]
                let newEven = (currentEven * factorEven + currentOdd * factorOdd) % MOD
                let newOdd = (currentEven * factorOdd + currentOdd * factorEven) % MOD
                currentEven = newEven
                currentOdd = newOdd
            }
            edge = next[edge]
        }
        even[u] = currentEven
        odd[u] = currentOdd
        if (u == 1) {
            connectedOddSum = (connectedOddSum + currentOdd) % MOD
        } else {
            connectedOddSum = (connectedOddSum + boundaryWeight * currentOdd) % MOD
        }
        i -= 1
    }

    let answer = power(k, n + 1) * connectedOddSum % MOD
    println(answer)
}
