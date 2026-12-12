import std.env.*
import std.convert.*
import std.collection.*

class Fenwick {
    let n: Int64
    let tree: Array<Int64>

    init(n: Int64) {
        this.n = n
        this.tree = Array<Int64>(n + 1, { _ => 0 })
    }

    func clear(): Unit {
        var i: Int64 = 1
        while (i <= n) {
            tree[i] = 0
            i += 1
        }
    }

    func add(pos0: Int64, delta: Int64): Unit {
        var pos = pos0 + 1
        while (pos <= n) {
            tree[pos] += delta
            pos += pos & (-pos)
        }
    }

    func prefix(count: Int64): Int64 {
        var pos = count
        var result: Int64 = 0
        while (pos > 0) {
            result += tree[pos]
            pos -= pos & (-pos)
        }
        return result
    }
}

func refineOrder(source: Array<Int64>, target: Array<Int64>, keys: Array<Int64>, bit: Int64): Unit {
    let n = source.size
    var zeroCount: Int64 = 0
    var i: Int64 = 0
    while (i < n) {
        if ((keys[source[i]] & bit) == 0) {
            zeroCount += 1
        }
        i += 1
    }

    var zeroPos: Int64 = 0
    var onePos = zeroCount
    i = 0
    while (i < n) {
        let id = source[i]
        if ((keys[id] & bit) == 0) {
            target[zeroPos] = id
            zeroPos += 1
        } else {
            target[onePos] = id
            onePos += 1
        }
        i += 1
    }
}

main() {
    let reader = getStdIn()
    let q = Int64.parse(reader.readln().getOrThrow())
    let opType = Array<Int64>(q, { _ => 0 })
    let value = Array<Int64>(q, { _ => 0 })
    let eventId = Array<Int64>(q, { _ => -1 })

    let valueToId = HashMap<Int64, Int64>(q)
    let updateList = ArrayList<Int64>()
    let queryList = ArrayList<Int64>()

    var i: Int64 = 0
    while (i < q) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let op = line[0]
        let x = line[1]
        opType[i] = op
        value[i] = x
        if (op == 1) {
            if (valueToId.contains(x)) {
                eventId[i] = valueToId.get(x).getOrThrow()
            } else {
                let id = updateList.size
                valueToId[x] = id
                updateList.add(x)
                eventId[i] = id
            }
        } else {
            eventId[i] = queryList.size
            queryList.add(x)
        }
        i += 1
    }

    let updateCount = updateList.size
    let queryCount = queryList.size
    let updateValue = Array<Int64>(updateCount, { j => updateList[j] })
    let queryValue = Array<Int64>(queryCount, { j => queryList[j] })
    let delta = Array<Int64>(q, { _ => 0 })
    let answer = Array<Int64>(queryCount, { _ => 0 })

    let active = Array<Bool>(updateCount, { _ => false })
    var currentSize: Int64 = 0
    i = 0
    while (i < q) {
        if (opType[i] == 1) {
            let id = eventId[i]
            if (active[id]) {
                active[id] = false
                delta[i] = -1
                currentSize -= 1
            } else {
                active[id] = true
                delta[i] = 1
                currentSize += 1
            }
        } else if ((value[i] & 1) != 0) {
            answer[eventId[i]] += currentSize
        }
        i += 1
    }

    var updateOrder = Array<Int64>(updateCount, { j => j })
    var updateBuffer = Array<Int64>(updateCount, { _ => 0 })
    let updatePosition = Array<Int64>(updateCount, { _ => 0 })

    let negativeQuery = Array<Int64>(queryCount, { j => 1073741824 - queryValue[j] })
    var queryOrder = Array<Int64>(queryCount, { j => j })
    var queryBuffer = Array<Int64>(queryCount, { _ => 0 })
    let queryRank = Array<Int64>(queryCount, { _ => 0 })

    let fenwick = Fenwick(updateCount)
    var power: Int64 = 2
    while (power <= 536870912) {
        let nextBit = power / 2
        refineOrder(updateOrder, updateBuffer, updateValue, nextBit)
        let oldUpdateOrder = updateOrder
        updateOrder = updateBuffer
        updateBuffer = oldUpdateOrder

        refineOrder(queryOrder, queryBuffer, negativeQuery, nextBit)
        let oldQueryOrder = queryOrder
        queryOrder = queryBuffer
        queryBuffer = oldQueryOrder

        i = 0
        while (i < updateCount) {
            updatePosition[updateOrder[i]] = i
            i += 1
        }

        let mask = power - 1
        var updatePointer: Int64 = 0
        var j: Int64 = 0
        while (j < queryCount) {
            let queryId = queryOrder[j]
            let threshold = negativeQuery[queryId] & mask
            if (threshold == 0) {
                queryRank[queryId] = updateCount
            } else {
                while (updatePointer < updateCount &&
                    (updateValue[updateOrder[updatePointer]] & mask) < threshold) {
                    updatePointer += 1
                }
                queryRank[queryId] = updatePointer
            }
            j += 1
        }

        fenwick.clear()
        currentSize = 0
        i = 0
        while (i < q) {
            if (opType[i] == 1) {
                let d = delta[i]
                fenwick.add(updatePosition[eventId[i]], d)
                currentSize += d
            } else {
                let queryId = eventId[i]
                let belowThreshold = fenwick.prefix(queryRank[queryId])
                if ((value[i] & power) != 0) {
                    answer[queryId] += belowThreshold
                } else {
                    answer[queryId] += currentSize - belowThreshold
                }
            }
            i += 1
        }

        power *= 2
    }

    i = 0
    while (i < queryCount) {
        println(answer[i])
        i += 1
    }
}
