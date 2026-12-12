import std.env.*
import std.convert.*

var INF: Int64 = 1000000000000000000
var tree = Array<Int64>(0, { _ => 0 })

func build(node: Int64, l: Int64, r: Int64, a: Array<Int64>): Unit {
    if (l == r) {
        tree[node] = a[l]
        return
    }
    let mid = (l + r) / 2
    build(node * 2, l, mid, a)
    build(node * 2 + 1, mid + 1, r, a)
    if (tree[node * 2] < tree[node * 2 + 1]) {
        tree[node] = tree[node * 2]
    } else {
        tree[node] = tree[node * 2 + 1]
    }
}

func update(node: Int64, l: Int64, r: Int64, pos: Int64): Unit {
    if (l == r) {
        tree[node] = INF
        return
    }
    let mid = (l + r) / 2
    if (pos <= mid) {
        update(node * 2, l, mid, pos)
    } else {
        update(node * 2 + 1, mid + 1, r, pos)
    }
    if (tree[node * 2] < tree[node * 2 + 1]) {
        tree[node] = tree[node * 2]
    } else {
        tree[node] = tree[node * 2 + 1]
    }
}

func findFirst(node: Int64, l: Int64, r: Int64, money: Int64): Int64 {
    if (tree[node] > money) {
        return -1
    }
    if (l == r) {
        return l
    }
    let mid = (l + r) / 2
    let res = findFirst(node * 2, l, mid, money)
    if (res != -1) {
        return res
    }
    return findFirst(node * 2 + 1, mid + 1, r, money)
}

main() {
    let reader = getStdIn()
    let line0 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let nn = line0[0]
    let mm = line0[1]
    let av = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let xs = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var a = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 1..=nn) {
        a[i] = av[i - 1]
    }
    tree = Array<Int64>(4 * nn + 5, { _ => 0 })
    build(1, 1, nn, a)
    for (j in 0..mm) {
        var money = xs[j]
        var line = StringBuilder()
        var cnt: Int64 = 0
        while (true) {
            let p = findFirst(1, 1, nn, money)
            if (p == -1) {
                break
            }
            if (cnt > 0) {
                line.append(" ")
            }
            line.append(p)
            cnt += 1
            money -= a[p]
            update(1, 1, nn, p)
        }
        print(cnt)
        if (cnt > 0) {
            print(" ")
            print(line)
        }
        println()
    }
}
