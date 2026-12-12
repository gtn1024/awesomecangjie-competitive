import std.convert.*
import std.env.*

func cycleDist(x: Int64, y: Int64, n: Int64): Int64 {
    var d = y - x
    if (d <= 0) {
        d = d + n
    }
    return d
}

class Bit {
    let n: Int64
    let t: Array<Int32>

    init(n0: Int64) {
        this.n = n0
        this.t = Array<Int32>(n0 + 1, { _ => 0 })
    }

    func add(i: Int64, d: Int32): Unit {
        var x = i
        while (x <= this.n) {
            this.t[x] = this.t[x] + d
            x = x + (x & -x)
        }
    }

    func prefix(i: Int64): Int64 {
        var s: Int64 = 0
        var x = i
        while (x > 0) {
            s = s + Int64(this.t[x])
            x = x - (x & -x)
        }
        return s
    }

    func kth(k: Int64): Int64 {
        var step: Int64 = 1
        while (step <= this.n) {
            step = step * 2
        }
        step = step / 2
        var pos: Int64 = 0
        var kk = k
        while (step > 0) {
            if (pos + step <= this.n) {
                let v = Int64(this.t[pos + step])
                if (v < kk) {
                    pos = pos + step
                    kk = kk - v
                }
            }
            step = step / 2
        }
        return pos + 1
    }
}

class Periods {
    let n: Int64
    let a: Array<Int64>
    let step: Array<Int64>
    let prime: Array<Int64>
    let bad: Array<Int64>
    let m: Int64

    init(n0: Int64, a0: Array<Int64>) {
        this.n = n0
        this.a = a0
        this.step = Array<Int64>(80, { _ => 0 })
        this.prime = Array<Int64>(80, { _ => 0 })
        this.bad = Array<Int64>(80, { _ => 0 })
        var cnt: Int64 = 0
        var rest = n0
        var p: Int64 = 2
        while (p <= rest / p) {
            if (rest % p == 0) {
                var power: Int64 = 1
                while (rest % p == 0) {
                    rest = rest / p
                    power = power * p
                    this.step[cnt] = n0 / power
                    this.prime[cnt] = p
                    cnt = cnt + 1
                }
            }
            p = p + 1
        }
        if (rest > 1) {
            this.step[cnt] = n0 / rest
            this.prime[cnt] = rest
            cnt = cnt + 1
        }
        this.m = cnt
        for (k in 0..cnt) {
            let d = this.step[k]
            var c: Int64 = 0
            for (i in 0..n0) {
                var j = i + d
                if (j >= n0) {
                    j = j - n0
                }
                if (this.a[i] != this.a[j]) {
                    c = c + 1
                }
            }
            this.bad[k] = c
        }
    }

    func change(x: Int64, value: Int64): Unit {
        let old = this.a[x]
        if (old != value) {
            for (k in 0..this.m) {
                let d = this.step[k]
                var left = x - d
                if (left < 0) {
                    left = left + this.n
                }
                var right = x + d
                if (right >= this.n) {
                    right = right - this.n
                }
                let ar = this.a[right]
                let al = this.a[left]
                var delta: Int64 = 0
                if (value != ar) {
                    delta = delta + 1
                }
                if (al != value) {
                    delta = delta + 1
                }
                if (old != ar) {
                    delta = delta - 1
                }
                if (al != old) {
                    delta = delta - 1
                }
                this.bad[k] = this.bad[k] + delta
            }
            this.a[x] = value
        }
    }

    func answer(): Int64 {
        var result = this.n
        for (k in 0..this.m) {
            if (this.bad[k] == 0) {
                result = result / this.prime[k]
            }
        }
        return result
    }
}

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let q = head[1]
    let sbytes = reader.readln().getOrThrow().toArray()
    let letters = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        letters[i] = Int64(sbytes[i]) - 97
    }
    let a = Array<Int64>(n, { _ => n })
    let firstPos = Array<Int64>(26, { _ => -1 })
    let prevPos = Array<Int64>(26, { _ => -1 })
    for (i in 0..n) {
        let c = letters[i]
        if (firstPos[c] < 0) {
            firstPos[c] = i
        }
        if (prevPos[c] >= 0) {
            a[prevPos[c]] = i - prevPos[c]
        }
        prevPos[c] = i
    }
    for (c in 0..26) {
        if (firstPos[c] >= 0) {
            a[prevPos[c]] = firstPos[c] + n - prevPos[c]
        }
    }
    let bits = Array<Bit>(26, { _ => Bit(n) })
    let counts = Array<Int64>(26, { _ => 0 })
    for (i in 0..n) {
        let c = letters[i]
        bits[c].add(i + 1, 1)
        counts[c] = counts[c] + 1
    }
    let periods = Periods(n, a)
    for (_ in 0..q) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let p = Int64.parse(parts[0]) - 1
        let cb = parts[1].toArray()
        let c = Int64(cb[0]) - 97
        let oc = letters[p]
        if (oc != c) {
            let oldBit = bits[oc]
            let oldCnt = counts[oc]
            if (oldCnt > 1) {
                let lt = oldBit.prefix(p)
                var bv: Int64
                if (lt > 0) {
                    bv = oldBit.kth(lt) - 1
                } else {
                    bv = oldBit.kth(oldCnt) - 1
                }
                let le = oldBit.prefix(p + 1)
                var av: Int64
                if (le < oldCnt) {
                    av = oldBit.kth(le + 1) - 1
                } else {
                    av = oldBit.kth(1) - 1
                }
                periods.change(bv, cycleDist(bv, av, n))
            }
            oldBit.add(p + 1, -1)
            counts[oc] = oldCnt - 1
            let newBit = bits[c]
            let newCnt = counts[c]
            if (newCnt == 0) {
                periods.change(p, n)
            } else {
                let le = newBit.prefix(p + 1)
                var av: Int64
                if (le < newCnt) {
                    av = newBit.kth(le + 1) - 1
                } else {
                    av = newBit.kth(1) - 1
                }
                let lt = newBit.prefix(av)
                var bv: Int64
                if (lt > 0) {
                    bv = newBit.kth(lt) - 1
                } else {
                    bv = newBit.kth(newCnt) - 1
                }
                periods.change(bv, cycleDist(bv, p, n))
                periods.change(p, cycleDist(p, av, n))
            }
            newBit.add(p + 1, 1)
            counts[c] = newCnt + 1
            letters[p] = c
        }
        println(periods.answer())
    }
}
