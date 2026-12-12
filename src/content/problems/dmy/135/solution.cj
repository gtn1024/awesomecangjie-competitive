import std.convert.*
import std.env.*

func findRoot(parent: Array<Int64>, start: Int64): Int64 {
    var x = start
    while (parent[x] != x) {
        parent[x] = parent[parent[x]]
        x = parent[x]
    }
    return x
}

func edgeLength(weight: Array<Int64>, x: Int64, y: Int64): Int64 {
    if (weight[x] >= weight[y]) {
        return weight[x] - weight[y]
    }
    return weight[y] - weight[x]
}

func reconstructionDistanceSum(
    n: Int64,
    graphOffset: Array<Int64>,
    graphTo: Array<Int64>,
    queryOffset: Array<Int64>,
    queryVertex: Array<Int64>,
    increasing: Bool
): Int64 {
    let nodeCount = 2 * n
    let parent = Array<Int64>(nodeCount + 1, { _ => 0 })
    let active = Array<Int64>(n + 1, { _ => 0 })
    let mark = Array<Int64>(nodeCount + 1, { _ => 0 })
    let roots = Array<Int64>(n + 1, { _ => 0 })
    let weight = Array<Int64>(nodeCount + 1, { _ => 0 })
    let treeU = Array<Int64>(nodeCount, { _ => 0 })
    let treeV = Array<Int64>(nodeCount, { _ => 0 })

    var i: Int64 = 1
    while (i <= nodeCount) {
        parent[i] = i
        i += 1
    }
    i = 1
    while (i <= n) {
        weight[i] = i
        weight[n + i] = i
        i += 1
    }

    var edgeCount: Int64 = 0
    var stamp: Int64 = 0
    var step: Int64 = 1
    while (step <= n) {
        let v = if (increasing) { step } else { n - step + 1 }
        let newNode = n + v
        active[v] = 1
        parent[v] = newNode
        parent[newNode] = newNode

        treeU[edgeCount] = newNode
        treeV[edgeCount] = v
        edgeCount += 1

        stamp += 1
        var rootCount: Int64 = 0
        var pos = graphOffset[v]
        while (pos < graphOffset[v + 1]) {
            let to = graphTo[pos]
            if (active[to] == 1) {
                let root = findRoot(parent, to)
                if (root != newNode && mark[root] != stamp) {
                    mark[root] = stamp
                    roots[rootCount] = root
                    rootCount += 1
                }
            }
            pos += 1
        }

        var j: Int64 = 0
        while (j < rootCount) {
            let root = roots[j]
            treeU[edgeCount] = newNode
            treeV[edgeCount] = root
            edgeCount += 1
            parent[root] = newNode
            j += 1
        }
        step += 1
    }

    let treeDegree = Array<Int64>(nodeCount + 1, { _ => 0 })
    i = 0
    while (i < edgeCount) {
        treeDegree[treeU[i]] += 1
        treeDegree[treeV[i]] += 1
        i += 1
    }
    let treeOffset = Array<Int64>(nodeCount + 2, { _ => 0 })
    i = 1
    while (i <= nodeCount) {
        treeOffset[i + 1] = treeOffset[i] + treeDegree[i]
        i += 1
    }
    let treeCursor = Array<Int64>(nodeCount + 1, { _ => 0 })
    i = 1
    while (i <= nodeCount) {
        treeCursor[i] = treeOffset[i]
        i += 1
    }
    let treeTo = Array<Int64>(2 * edgeCount, { _ => 0 })
    i = 0
    while (i < edgeCount) {
        let x = treeU[i]
        let y = treeV[i]
        treeTo[treeCursor[x]] = y
        treeCursor[x] += 1
        treeTo[treeCursor[y]] = x
        treeCursor[y] += 1
        i += 1
    }

    let removed = Array<Int64>(nodeCount + 1, { _ => 0 })
    let temporaryParent = Array<Int64>(nodeCount + 1, { _ => 0 })
    let subtreeSize = Array<Int64>(nodeCount + 1, { _ => 0 })
    let temporaryDistance = Array<Int64>(nodeCount + 1, { _ => 0 })
    let stack = Array<Int64>(nodeCount + 1, { _ => 0 })
    let componentNodes = Array<Int64>(nodeCount + 1, { _ => 0 })
    let tasks = Array<Int64>(nodeCount + 1, { _ => 0 })

    let chainWidth: Int64 = 20
    let chainSlots = (n + 1) * chainWidth
    let chainLength = Array<Int64>(n + 1, { _ => 0 })
    let chainCentroid = Array<Int64>(chainSlots, { _ => 0 })
    let chainDistance = Array<Int64>(chainSlots, { _ => 0 })
    let chainBranch = Array<Int64>(chainSlots, { _ => -1 })

    var taskCount: Int64 = 1
    tasks[0] = 1
    var branchCount: Int64 = 0

    while (taskCount > 0) {
        taskCount -= 1
        let start = tasks[taskCount]
        if (removed[start] == 1) {
            continue
        }

        var stackSize: Int64 = 1
        stack[0] = start
        temporaryParent[start] = 0
        var componentSize: Int64 = 0
        while (stackSize > 0) {
            stackSize -= 1
            let x = stack[stackSize]
            componentNodes[componentSize] = x
            componentSize += 1
            var pos = treeOffset[x]
            while (pos < treeOffset[x + 1]) {
                let y = treeTo[pos]
                if (removed[y] == 0 && y != temporaryParent[x]) {
                    temporaryParent[y] = x
                    stack[stackSize] = y
                    stackSize += 1
                }
                pos += 1
            }
        }

        i = 0
        while (i < componentSize) {
            subtreeSize[componentNodes[i]] = 1
            i += 1
        }
        i = componentSize
        while (i > 0) {
            i -= 1
            let x = componentNodes[i]
            let p = temporaryParent[x]
            if (p != 0) {
                subtreeSize[p] += subtreeSize[x]
            }
        }

        var centroid = start
        i = 0
        while (i < componentSize) {
            let x = componentNodes[i]
            var largestPart = componentSize - subtreeSize[x]
            var pos = treeOffset[x]
            while (pos < treeOffset[x + 1]) {
                let y = treeTo[pos]
                if (removed[y] == 0 && temporaryParent[y] == x && subtreeSize[y] > largestPart) {
                    largestPart = subtreeSize[y]
                }
                pos += 1
            }
            if (2 * largestPart <= componentSize) {
                centroid = x
                break
            }
            i += 1
        }

        if (centroid <= n) {
            let length = chainLength[centroid]
            let slot = centroid * chainWidth + length
            chainCentroid[slot] = centroid
            chainDistance[slot] = 0
            chainBranch[slot] = -1
            chainLength[centroid] = length + 1
        }

        removed[centroid] = 1
        var adjacentPos = treeOffset[centroid]
        while (adjacentPos < treeOffset[centroid + 1]) {
            let first = treeTo[adjacentPos]
            if (removed[first] == 0) {
                let currentBranch = branchCount
                branchCount += 1
                tasks[taskCount] = first
                taskCount += 1

                stackSize = 1
                stack[0] = first
                temporaryParent[first] = centroid
                temporaryDistance[first] = edgeLength(weight, centroid, first)
                while (stackSize > 0) {
                    stackSize -= 1
                    let x = stack[stackSize]
                    if (x <= n) {
                        let length = chainLength[x]
                        let slot = x * chainWidth + length
                        chainCentroid[slot] = centroid
                        chainDistance[slot] = temporaryDistance[x]
                        chainBranch[slot] = currentBranch
                        chainLength[x] = length + 1
                    }
                    var pos = treeOffset[x]
                    while (pos < treeOffset[x + 1]) {
                        let y = treeTo[pos]
                        if (removed[y] == 0 && y != temporaryParent[x]) {
                            temporaryParent[y] = x
                            temporaryDistance[y] = temporaryDistance[x] + edgeLength(weight, x, y)
                            stack[stackSize] = y
                            stackSize += 1
                        }
                        pos += 1
                    }
                }
            }
            adjacentPos += 1
        }
    }

    let centroidCount = Array<Int64>(nodeCount + 1, { _ => 0 })
    let centroidDistanceSum = Array<Int64>(nodeCount + 1, { _ => 0 })
    let branchActiveCount = Array<Int64>(nodeCount + 1, { _ => 0 })
    let branchDistanceSum = Array<Int64>(nodeCount + 1, { _ => 0 })

    var answer: Int64 = 0
    var threshold = n
    while (threshold >= 1) {
        var level: Int64 = 0
        while (level < chainLength[threshold]) {
            let slot = threshold * chainWidth + level
            let centroid = chainCentroid[slot]
            let distance = chainDistance[slot]
            centroidCount[centroid] += 1
            centroidDistanceSum[centroid] += distance
            let branch = chainBranch[slot]
            if (branch >= 0) {
                branchActiveCount[branch] += 1
                branchDistanceSum[branch] += distance
            }
            level += 1
        }

        var queryPos = queryOffset[threshold]
        while (queryPos < queryOffset[threshold + 1]) {
            let vertex = queryVertex[queryPos]
            var distanceSum: Int64 = 0
            level = 0
            while (level < chainLength[vertex]) {
                let slot = vertex * chainWidth + level
                let centroid = chainCentroid[slot]
                let distance = chainDistance[slot]
                distanceSum += centroidDistanceSum[centroid] + centroidCount[centroid] * distance
                let branch = chainBranch[slot]
                if (branch >= 0) {
                    distanceSum -= branchDistanceSum[branch] + branchActiveCount[branch] * distance
                }
                level += 1
            }
            answer += distanceSum
            queryPos += 1
        }
        threshold -= 1
    }
    return answer
}

main() {
    let reader = getStdIn()
    let firstLine = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = firstLine[0]
    let m = firstLine[1]

    let edgeU = Array<Int64>(m, { _ => 0 })
    let edgeV = Array<Int64>(m, { _ => 0 })
    let graphDegree = Array<Int64>(n + 1, { _ => 0 })
    var i: Int64 = 0
    while (i < m) {
        let edge = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = edge[0]
        let v = edge[1]
        edgeU[i] = u
        edgeV[i] = v
        graphDegree[u] += 1
        graphDegree[v] += 1
        i += 1
    }

    let graphOffset = Array<Int64>(n + 2, { _ => 0 })
    i = 1
    while (i <= n) {
        graphOffset[i + 1] = graphOffset[i] + graphDegree[i]
        i += 1
    }
    let graphCursor = Array<Int64>(n + 1, { _ => 0 })
    i = 1
    while (i <= n) {
        graphCursor[i] = graphOffset[i]
        i += 1
    }
    let graphTo = Array<Int64>(2 * m, { _ => 0 })
    i = 0
    while (i < m) {
        let u = edgeU[i]
        let v = edgeV[i]
        graphTo[graphCursor[u]] = v
        graphCursor[u] += 1
        graphTo[graphCursor[v]] = u
        graphCursor[v] += 1
        i += 1
    }

    let divisorCount = Array<Int64>(n + 1, { _ => 0 })
    var divisor: Int64 = 1
    while (divisor <= n) {
        var multiple = divisor
        while (multiple <= n) {
            divisorCount[multiple] += 1
            multiple += divisor
        }
        divisor += 1
    }
    let queryOffset = Array<Int64>(n + 2, { _ => 0 })
    i = 1
    while (i <= n) {
        queryOffset[i + 1] = queryOffset[i] + divisorCount[i]
        i += 1
    }
    let queryCursor = Array<Int64>(n + 1, { _ => 0 })
    i = 1
    while (i <= n) {
        queryCursor[i] = queryOffset[i]
        i += 1
    }
    let queryVertex = Array<Int64>(queryOffset[n + 1], { _ => 0 })
    divisor = 1
    while (divisor <= n) {
        var multiple = divisor
        while (multiple <= n) {
            queryVertex[queryCursor[multiple]] = divisor
            queryCursor[multiple] += 1
            multiple += divisor
        }
        divisor += 1
    }

    let increasingSum = reconstructionDistanceSum(n, graphOffset, graphTo, queryOffset, queryVertex, true)
    let decreasingSum = reconstructionDistanceSum(n, graphOffset, graphTo, queryOffset, queryVertex, false)
    println(((increasingSum + decreasingSum) / 2).toString())
}
