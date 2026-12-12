import std.console.*
import std.convert.*
import std.collection.*

// P243 [R39G] 数字
// answer = sum_b min(n, 2^(B-b) - F_b), F_b = #b-blocks fully in forbidden union.
// Maintain disjoint forbidden intervals in an iterative treap, F_b per bit, and
// the running answer. Each insertion absorbs overlapping/adjacent intervals.

let B: Int64 = 30
let BUFSIZE: Int64 = 15000000

var gKey = ArrayList<Int64>(0)
var gVal = ArrayList<Int64>(0)
var gPri = ArrayList<Int64>(0)
var gLeft = ArrayList<Int64>(0)
var gRight = ArrayList<Int64>(0)
var gParent = ArrayList<Int64>(0)
var gRoot: Int64 = 0
var gRandState: UInt64 = 88172645463325252

func nextRand(): Int64 {
    var x = gRandState
    x = x ^ (x << 13)
    x = x ^ (x >> 7)
    x = x ^ (x << 17)
    gRandState = x
    return Int64(x & UInt64(0x3FFFFFFF))
}

func initTreap(): Unit {
    gKey.add(0)
    gVal.add(0)
    gPri.add(0)
    gLeft.add(0)
    gRight.add(0)
    gParent.add(0)
}

func newNode(k: Int64, v: Int64): Int64 {
    gKey.add(k)
    gVal.add(v)
    gPri.add(nextRand())
    gLeft.add(0)
    gRight.add(0)
    gParent.add(0)
    return gKey.size - 1
}

func rotateUp(node: Int64): Unit {
    let p = gParent[node]
    if (p == 0) {
        return
    }
    let gp = gParent[p]
    if (gLeft[p] == node) {
        gLeft[p] = gRight[node]
        if (gRight[node] != 0) {
            gParent[gRight[node]] = p
        }
        gRight[node] = p
    } else {
        gRight[p] = gLeft[node]
        if (gLeft[node] != 0) {
            gParent[gLeft[node]] = p
        }
        gLeft[node] = p
    }
    gParent[p] = node
    gParent[node] = gp
    if (gp != 0) {
        if (gLeft[gp] == p) {
            gLeft[gp] = node
        } else {
            gRight[gp] = node
        }
    } else {
        gRoot = node
    }
}

func insertNode(k: Int64, v: Int64): Unit {
    let nd = newNode(k, v)
    if (gRoot == 0) {
        gRoot = nd
        return
    }
    var cur = gRoot
    while (true) {
        if (k <= gKey[cur]) {
            if (gLeft[cur] == 0) {
                gLeft[cur] = nd
                gParent[nd] = cur
                break
            }
            cur = gLeft[cur]
        } else {
            if (gRight[cur] == 0) {
                gRight[cur] = nd
                gParent[nd] = cur
                break
            }
            cur = gRight[cur]
        }
    }
    while (gParent[nd] != 0 && gPri[nd] > gPri[gParent[nd]]) {
        rotateUp(nd)
    }
}

// delete node by reference (already located). Rotates it down to a leaf.
func deleteNode(node: Int64): Unit {
    while (gLeft[node] != 0 || gRight[node] != 0) {
        let l = gLeft[node]
        let r = gRight[node]
        var up: Int64 = 0
        if (l == 0) {
            up = r
        } else if (r == 0) {
            up = l
        } else if (gPri[l] > gPri[r]) {
            up = l
        } else {
            up = r
        }
        rotateUp(up)
    }
    let p = gParent[node]
    if (p == 0) {
        gRoot = 0
    } else {
        if (gLeft[p] == node) {
            gLeft[p] = 0
        } else {
            gRight[p] = 0
        }
    }
}

func floorNode(k: Int64): Int64 {
    var node = gRoot
    var best = Int64(0)
    while (node != 0) {
        if (gKey[node] <= k) {
            best = node
            node = gRight[node]
        } else {
            node = gLeft[node]
        }
    }
    return best
}

main() {
    initTreap()
    let reader = Console.stdIn
    var buf = Array<Byte>(BUFSIZE, { _ => 0 })
    let nBytes = reader.read(buf)
    var pos = Int64(0)
    let bytes = buf

    // parse n
    var n = Int64(0)
    while (pos < nBytes) {
        let c = bytes[pos]
        if (c >= 48 && c <= 57) {
            break
        }
        pos += 1
    }
    while (pos < nBytes) {
        let c = bytes[pos]
        if (c < 48 || c > 57) {
            break
        }
        n = n * 10 + Int64(c - 48)
        pos += 1
    }
    // parse q
    var q = Int64(0)
    while (pos < nBytes) {
        let c = bytes[pos]
        if (c >= 48 && c <= 57) {
            break
        }
        pos += 1
    }
    while (pos < nBytes) {
        let c = bytes[pos]
        if (c < 48 || c > 57) {
            break
        }
        q = q * 10 + Int64(c - 48)
        pos += 1
    }

    var F = Array<Int64>(B, { _: Int64 => 0 })
    var cap = Array<Int64>(B, { _: Int64 => 0 })
    var ans = Int64(0)
    var bi = Int64(0)
    while (bi < B) {
        let c = Int64(1) << (B - bi)
        cap[bi] = c
        var s = c
        if (s > n) {
            s = n
        }
        ans += s
        bi += 1
    }

    var qi = Int64(0)
    while (qi < q) {
        // parse l
        var l = Int64(0)
        while (pos < nBytes) {
            let c = bytes[pos]
            if (c >= 48 && c <= 57) {
                break
            }
            pos += 1
        }
        while (pos < nBytes) {
            let c = bytes[pos]
            if (c < 48 || c > 57) {
                break
            }
            l = l * 10 + Int64(c - 48)
            pos += 1
        }
        // parse r
        var r = Int64(0)
        while (pos < nBytes) {
            let c = bytes[pos]
            if (c >= 48 && c <= 57) {
                break
            }
            pos += 1
        }
        while (pos < nBytes) {
            let c = bytes[pos]
            if (c < 48 || c > 57) {
                break
            }
            r = r * 10 + Int64(c - 48)
            pos += 1
        }
        qi += 1

        // absorb overlapping/adjacent intervals: floorNode(r+1) while value >= l-1
        var absorbedL = ArrayList<Int64>(0)
        var absorbedR = ArrayList<Int64>(0)
        var L = l
        var R = r
        var keepGoing = true
        while (keepGoing) {
            let nd = floorNode(r + 1)
            if (nd == 0) {
                keepGoing = false
            } else {
                let kl = gKey[nd]
                let rv = gVal[nd]
                if (rv >= l - 1) {
                    absorbedL.add(kl)
                    absorbedR.add(rv)
                    if (kl < L) {
                        L = kl
                    }
                    if (rv > R) {
                        R = rv
                    }
                    deleteNode(nd)
                } else {
                    keepGoing = false
                }
            }
        }

        // per-bit delta update
        let asize = absorbedL.size
        var bb = Int64(0)
        while (bb < B) {
            let size = Int64(1) << bb
            let hiM = (R + 1) / size
            let loM = (L + size - 1) / size
            var fm = hiM - loM
            if (fm < 0) {
                fm = 0
            }
            var delta = fm
            var ai2 = Int64(0)
            while (ai2 < asize) {
                let al = absorbedL[ai2]
                let ar = absorbedR[ai2]
                let hiA = (ar + 1) / size
                let loA = (al + size - 1) / size
                var da = hiA - loA
                if (da < 0) {
                    da = 0
                }
                delta -= da
                ai2 += 1
            }
            if (delta != 0) {
                var oldS = cap[bb] - F[bb]
                if (oldS > n) {
                    oldS = n
                }
                F[bb] += delta
                var newS = cap[bb] - F[bb]
                if (newS > n) {
                    newS = n
                }
                ans += newS - oldS
            }
            bb += 1
        }

        insertNode(L, R)
        println(ans)
    }
}
