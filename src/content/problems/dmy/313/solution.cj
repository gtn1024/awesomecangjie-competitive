import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let next = Array<Int64>(n, { _ => 0 })
    let cost = Array<Int64>(n, { _ => 0 })
    let indegree = Array<Int64>(n, { _ => 0 })

    for (i in 0..n) {
        let input = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        next[i] = input[0] - 1
        cost[i] = input[1]
        indegree[next[i]] += 1
    }

    let queue = Array<Int64>(n, { _ => 0 })
    var head: Int64 = 0
    var tail: Int64 = 0
    for (i in 0..n) {
        if (indegree[i] == 0) {
            queue[tail] = i
            tail += 1
        }
    }

    while (head < tail) {
        let u = queue[head]
        head += 1
        let v = next[u]
        indegree[v] -= 1
        if (indegree[v] == 0) {
            queue[tail] = v
            tail += 1
        }
    }

    var answer: Int64 = 0
    for (i in 0..n) {
        if (indegree[i] > 0) {
            var length: Int64 = 0
            var minimum = cost[i]
            var u = i
            while (indegree[u] > 0) {
                indegree[u] = 0
                length += 1
                if (cost[u] < minimum) {
                    minimum = cost[u]
                }
                u = next[u]
            }
            if (length % 2 == 1) {
                answer += minimum
            }
        }
    }

    println(answer)
}
