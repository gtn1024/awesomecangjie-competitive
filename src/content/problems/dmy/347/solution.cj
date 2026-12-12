import std.convert.*
import std.env.*

const MOD: Int64 = 998244353

func multiply(tree: Array<Int64>, target: Int64, left: Int64, right: Int64, dimension: Int64, cells: Int64) {
    let targetBase = target * cells
    let leftBase = left * cells
    let rightBase = right * cells
    var row: Int64 = 0
    while (row < dimension) {
        let targetRow = targetBase + row * dimension
        let leftRow = leftBase + row * dimension
        var column: Int64 = 0
        while (column < dimension) {
            var value: Int64 = 0
            var middle: Int64 = 0
            while (middle < dimension) {
                value += tree[leftRow + middle] * tree[rightBase + middle * dimension + column]
                middle += 1
            }
            tree[targetRow + column] = value % MOD
            column += 1
        }
        row += 1
    }
}

main() {
    let reader = getStdIn()
    let firstLine = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = firstLine[0]
    let k = firstLine[1]
    let dimension = k + 1
    let cells = dimension * dimension

    var size: Int64 = 1
    while (size < n) {
        size *= 2
    }
    let treeLength = size * 2 * cells
    let tree = Array<Int64>(treeLength, { _ => 0 })

    var position: Int64 = 0
    while (position < n) {
        let values = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let base = (size + position) * cells
        var column: Int64 = 0
        while (column < dimension) {
            tree[base + column] = 1
            column += 1
        }
        var runLength: Int64 = 1
        while (runLength <= k) {
            tree[base + runLength * dimension + runLength - 1] = values[runLength - 1] % MOD
            runLength += 1
        }
        position += 1
    }

    position = n
    while (position < size) {
        let base = (size + position) * cells
        var diagonal: Int64 = 0
        while (diagonal < dimension) {
            tree[base + diagonal * dimension + diagonal] = 1
            diagonal += 1
        }
        position += 1
    }

    var node = size - 1
    while (node > 0) {
        multiply(tree, node, node * 2 + 1, node * 2, dimension, cells)
        node -= 1
    }

    let q = Int64.parse(reader.readln().getOrThrow())
    var query: Int64 = 0
    while (query < q) {
        let update = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let index = update[0] - 1
        let runLength = update[1]
        node = size + index
        let leafBase = node * cells
        tree[leafBase + runLength * dimension + runLength - 1] = update[2] % MOD

        node /= 2
        while (node > 0) {
            multiply(tree, node, node * 2 + 1, node * 2, dimension, cells)
            node /= 2
        }

        var total: Int64 = 0
        var state: Int64 = 0
        while (state < dimension) {
            total += tree[cells + state * dimension]
            state += 1
        }
        println(total % MOD)
        query += 1
    }
}
