import std.console.*
import std.convert.*

func update(tree: Array<Int64>, size: Int64, pos: Int64, value: Int64): Unit {
    var node = size + pos
    tree[node] = value
    node /= 2
    while (node > 0) {
        let left = tree[node * 2]
        let right = tree[node * 2 + 1]
        tree[node] = if (left < right) { left } else { right }
        node /= 2
    }
}

func firstBefore(tree: Array<Int64>, size: Int64, leftBound: Int64): Int64 {
    var node: Int64 = 1
    while (node < size) {
        if (tree[node * 2] < leftBound) {
            node *= 2
        } else {
            node = node * 2 + 1
        }
    }
    return node - size
}

main() {
    let reader = Console.stdIn
    let firstLine = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = firstLine[0]
    let q = firstLine[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let limit: Int64 = 1000000
    let smallestPrime = Array<Int64>(limit + 1, { _ => 0 })
    var i: Int64 = 2
    while (i <= limit) {
        if (smallestPrime[i] == 0) {
            smallestPrime[i] = i
            if (i <= limit / i) {
                var multiple = i * i
                while (multiple <= limit) {
                    if (smallestPrime[multiple] == 0) {
                        smallestPrime[multiple] = i
                    }
                    multiple += i
                }
            }
        }
        i += 1
    }

    let rankByValue = Array<Int64>(limit + 1, { _ => -1 })
    var prime: Int64 = 2
    while (prime <= limit) {
        if (smallestPrime[prime] == prime) {
            var power = prime
            while (power <= limit) {
                rankByValue[power] = 0
                if (power > limit / prime) {
                    break
                }
                power *= prime
            }
        }
        prime += 1
    }

    var powerCount: Int64 = 0
    i = 2
    while (i <= limit) {
        if (rankByValue[i] >= 0) {
            powerCount += 1
        }
        i += 1
    }
    let totalPowers = powerCount + 1
    let powerValues = Array<Int64>(totalPowers, { _ => 0 })
    var rank: Int64 = 0
    i = 2
    while (i <= limit) {
        if (rankByValue[i] >= 0) {
            rankByValue[i] = rank
            powerValues[rank] = i
            rank += 1
        }
        i += 1
    }
    powerValues[powerCount] = 1000003

    let queryLeft = Array<Int64>(q, { _ => 0 })
    let nextQuery = Array<Int64>(q, { _ => -1 })
    let firstQuery = Array<Int64>(n + 1, { _ => -1 })
    let answers = Array<Int64>(q, { _ => 0 })
    var queryId: Int64 = 0
    while (queryId < q) {
        let query = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let left = query[0]
        let right = query[1]
        queryLeft[queryId] = left
        nextQuery[queryId] = firstQuery[right]
        firstQuery[right] = queryId
        queryId += 1
    }

    var treeSize: Int64 = 1
    while (treeSize < totalPowers) {
        treeSize *= 2
    }
    let infinity = n + 1
    let tree = Array<Int64>(treeSize * 2, { _ => infinity })
    i = 0
    while (i < totalPowers) {
        tree[treeSize + i] = 0
        i += 1
    }
    var node = treeSize - 1
    while (node > 0) {
        let left = tree[node * 2]
        let right = tree[node * 2 + 1]
        tree[node] = if (left < right) { left } else { right }
        node -= 1
    }

    var right: Int64 = 1
    while (right <= n) {
        var value = a[right - 1]
        while (value > 1) {
            let factor = smallestPrime[value]
            var factorPower = factor
            while (value % factor == 0) {
                update(tree, treeSize, rankByValue[factorPower], right)
                value /= factor
                factorPower *= factor
            }
        }

        queryId = firstQuery[right]
        while (queryId >= 0) {
            let missingRank = firstBefore(tree, treeSize, queryLeft[queryId])
            answers[queryId] = powerValues[missingRank] - 1
            queryId = nextQuery[queryId]
        }
        right += 1
    }

    i = 0
    while (i < q) {
        println(answers[i])
        i += 1
    }
}
