import std.convert.*
import std.env.*
import std.collection.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let b = s.toArray()

    var cnt = Array<Int64>(26, { _ => 0 })
    for (i in 0..n) {
        cnt[Int64(b[i]) - 97] += 1
    }

    var tEq: Int64 = 0
    for (a in 0..26) {
        let c = cnt[a]
        tEq += c * (c - 1) * (c - 2) / 6
    }

    // sweep over positions, pb[a] = occurrences of letter a before current position
    var pb = Array<Int64>(26, { _ => 0 })
    var wSum = Array<Int64>(26, { _ => 0 }) // wSum[a] = sum of pb[a] over all processed positions (inclusive)
    var vSum = Array<Int64>(26, { _ => 0 }) // vSum[a] = sum of pb[a] over processed positions with letter a
    var cA: Int64 = 0
    var cB: Int64 = 0
    var cC: Int64 = 0
    for (p in 0..n) {
        let c = Int64(b[p]) - 97
        // pattern x=y!=z: cA contribution
        cA += pb[c] * ((n - 1 - p) - (cnt[c] - pb[c] - 1))
        // pattern y=z!=x: cB contribution
        // mid count sum over pairs (p, q=current): (q - pb[c]) * pb[c] - (wSum[c] - vSum[c])
        cB += p * pb[c] - pb[c] * pb[c] - (wSum[c] - vSum[c])
        // pattern x=z!=y: cC contribution = sum over a!=c of pb[a]*(cnt[a]-pb[a])
        var tot: Int64 = 0
        for (a in 0..26) {
            tot += pb[a] * (cnt[a] - pb[a])
        }
        cC += tot - pb[c] * (cnt[c] - pb[c])
        // update sweeps
        for (a in 0..26) {
            wSum[a] += pb[a]
        }
        vSum[c] += pb[c]
        pb[c] += 1
    }

    // achievable swap pairs
    var first = Array<Int64>(26, { _ => -1 })
    var last = Array<Int64>(26, { _ => -1 })
    for (p in 0..n) {
        let c = Int64(b[p]) - 97
        if (first[c] < 0) {
            first[c] = p
        }
        last[c] = p
    }
    var totalUnequal = n * (n - 1) / 2
    for (a in 0..26) {
        totalUnequal -= cnt[a] * (cnt[a] - 1) / 2
    }
    // unachievable: p = first occurrence of its letter a, q = first occurrence of b after p, no a after q
    var posList = Array<ArrayList<Int64>>(26, { _ => ArrayList<Int64>() })
    for (p in 0..n) {
        posList[Int64(b[p]) - 97].add(p)
    }
    var unach: Int64 = 0
    for (a in 0..26) {
        if (first[a] < 0) {
            continue
        }
        for (bb in 0..26) {
            if (bb == a) {
                continue
            }
            let lst = posList[bb]
            for (t in 0..lst.size) {
                if (lst[t] > first[a]) {
                    if (last[a] <= lst[t]) {
                        unach += 1
                    }
                    break
                }
            }
        }
    }
    let achievable = totalUnequal - unach

    var ans = n * (n - 1) * (n - 2) / 6
    if (tEq > 0) {
        ans -= tEq - 1
    }
    ans -= cA + cB + cC
    ans += achievable
    println(ans)
}
