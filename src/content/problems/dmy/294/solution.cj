import std.env.*
import std.convert.*
import std.sort.*

class Fenwick {
    let n: Int64
    var count: Array<Int64>
    var sum: Array<Int64>

    init(n: Int64) {
        this.n = n
        this.count = Array<Int64>(n + 1, { _ => 0 })
        this.sum = Array<Int64>(n + 1, { _ => 0 })
    }

    func add(pos0: Int64, countDelta: Int64, sumDelta: Int64): Unit {
        var pos = pos0
        while (pos <= n) {
            count[pos] += countDelta
            sum[pos] += sumDelta
            pos += pos & (-pos)
        }
    }

    func countPrefix(pos0: Int64): Int64 {
        var pos = pos0
        var result: Int64 = 0
        while (pos > 0) {
            result += count[pos]
            pos -= pos & (-pos)
        }
        return result
    }

    func sumPrefix(pos0: Int64): Int64 {
        var pos = pos0
        var result: Int64 = 0
        while (pos > 0) {
            result += sum[pos]
            pos -= pos & (-pos)
        }
        return result
    }
}

func lowerBound(a: Array<Int64>, x: Int64): Int64 {
    var left: Int64 = 0
    var right = a.size
    while (left < right) {
        let mid = (left + right) / 2
        if (a[mid] < x) {
            left = mid + 1
        } else {
            right = mid
        }
    }
    return left
}

func upperBound(a: Array<Int64>, x: Int64): Int64 {
    var left: Int64 = 0
    var right = a.size
    while (left < right) {
        let mid = (left + right) / 2
        if (a[mid] <= x) {
            left = mid + 1
        } else {
            right = mid
        }
    }
    return left
}

func absolute(x: Int64): Int64 {
    if (x >= 0) {
        x
    } else {
        -x
    }
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let parentInput = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let charge = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let parent = Array<Int64>(n, { _ => -1 })
    let head = Array<Int64>(n, { _ => -1 })
    let next = Array<Int64>(n, { _ => -1 })
    for (u in 1..n) {
        let p = parentInput[u - 1] - 1
        parent[u] = p
        next[u] = head[p]
        head[p] = u
    }

    let subtreeSum = Array<Int64>(n, { i => charge[i] })
    var u = n - 1
    while (u >= 1) {
        subtreeSum[parent[u]] += subtreeSum[u]
        u -= 1
    }

    var health: Int64 = 0
    for (x in subtreeSum) {
        health += absolute(x)
    }

    let values = Array<Int64>(n, { i => subtreeSum[i] })
    sort(values)
    let fenwick = Fenwick(n)
    let answer = Array<Int64>(n, { _ => 0 })

    let stack = Array<Int64>(2 * n + 1, { _ => 0 })
    var top: Int64 = 0
    stack[top] = 1
    top += 1
    var pathCount: Int64 = 0
    var pathSum: Int64 = 0
    var pathAbsoluteSum: Int64 = 0

    while (top > 0) {
        top -= 1
        let event = stack[top]
        if (event > 0) {
            let node = event - 1
            let value = subtreeSum[node]
            let index = lowerBound(values, value) + 1
            fenwick.add(index, 1, value)
            pathCount += 1
            pathSum += value
            pathAbsoluteSum += absolute(value)

            let removed = charge[node]
            let bound = upperBound(values, removed)
            let leftCount = fenwick.countPrefix(bound)
            let leftSum = fenwick.sumPrefix(bound)
            let changed = removed * leftCount - leftSum + pathSum - leftSum - removed * (pathCount - leftCount)
            answer[node] = health - pathAbsoluteSum + changed

            stack[top] = -event
            top += 1
            var child = head[node]
            while (child >= 0) {
                stack[top] = child + 1
                top += 1
                child = next[child]
            }
        } else {
            let node = -event - 1
            let value = subtreeSum[node]
            let index = lowerBound(values, value) + 1
            fenwick.add(index, -1, -value)
            pathCount -= 1
            pathSum -= value
            pathAbsoluteSum -= absolute(value)
        }
    }

    for (i in 0..n) {
        if (i > 0) {
            print(" ")
        }
        print(answer[i])
    }
    println()
}
