import std.env.*
import std.convert.*

let MOD: Int64 = 998244353
let ROOT: Int64 = 3
let INV_TWO: Int64 = 499122177

func powMod(base: Int64, exponent: Int64): Int64 {
    var a = base
    var e = exponent
    var result: Int64 = 1
    while (e > 0) {
        if (e % 2 == 1) {
            result = result * a % MOD
        }
        a = a * a % MOD
        e /= 2
    }
    return result
}

// 正变换采用 DIF，输入为自然顺序，输出为位逆序。
func forwardNtt(a: Array<Int64>, roots: Array<Int64>): Unit {
    let size = a.size
    var length = size
    while (length >= 2) {
        let half = length / 2
        var start: Int64 = 0
        while (start < size) {
            var j: Int64 = 0
            while (j < half) {
                let x = a[start + j]
                let y = a[start + j + half]
                var sum = x + y
                if (sum >= MOD) {
                    sum -= MOD
                }
                var difference = x - y
                if (difference < 0) {
                    difference += MOD
                }
                a[start + j] = sum
                a[start + j + half] = difference * roots[half + j] % MOD
                j += 1
            }
            start += length
        }
        length /= 2
    }
}

// 逆变换采用 DIT，输入为位逆序，输出为自然顺序。
func inverseNtt(a: Array<Int64>, inverseRoots: Array<Int64>): Unit {
    let size = a.size
    var length: Int64 = 2
    while (length <= size) {
        let half = length / 2
        var start: Int64 = 0
        while (start < size) {
            var j: Int64 = 0
            while (j < half) {
                let x = a[start + j]
                let y = a[start + j + half] * inverseRoots[half + j] % MOD
                var sum = x + y
                if (sum >= MOD) {
                    sum -= MOD
                }
                var difference = x - y
                if (difference < 0) {
                    difference += MOD
                }
                a[start + j] = sum
                a[start + j + half] = difference
                j += 1
            }
            start += length
        }
        length *= 2
    }

    let inverseSize = powMod(size % MOD, MOD - 2)
    var i: Int64 = 0
    while (i < size) {
        a[i] = a[i] * inverseSize % MOD
        i += 1
    }
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())

    let fact = Array<Int64>(n + 1, { _ => 1 })
    var i: Int64 = 1
    while (i <= n) {
        fact[i] = fact[i - 1] * i % MOD
        i += 1
    }

    let inverseFact = Array<Int64>(n + 1, { _ => 1 })
    inverseFact[n] = powMod(fact[n], MOD - 2)
    i = n
    while (i >= 1) {
        inverseFact[i - 1] = inverseFact[i] * i % MOD
        i -= 1
    }

    // h 满足 1 / x = sum_{d | x} h[d]，这里做约数容斥。
    let h = Array<Int64>(n + 1, { _ => 0 })
    i = 1
    while (i <= n) {
        h[i] = fact[i - 1] * inverseFact[i] % MOD
        i += 1
    }
    var divisor: Int64 = 1
    while (divisor <= n) {
        var multiple = divisor * 2
        while (multiple <= n) {
            h[multiple] -= h[divisor]
            if (h[multiple] < 0) {
                h[multiple] += MOD
            }
            multiple += divisor
        }
        divisor += 1
    }

    let scale = Array<Int64>(n + 1, { _ => 0 })
    i = 1
    while (i <= n) {
        scale[i] = i * i % MOD * INV_TWO % MOD
        i += 1
    }

    var maximumLength: Int64 = 1
    while (maximumLength < n * 2 + 1) {
        maximumLength *= 2
    }
    let roots = Array<Int64>(maximumLength, { _ => 0 })
    let inverseRoots = Array<Int64>(maximumLength, { _ => 0 })
    var half: Int64 = 1
    while (half < maximumLength) {
        let root = powMod(ROOT, (MOD - 1) / (half * 2))
        let inverseRoot = powMod(root, MOD - 2)
        roots[half] = 1
        inverseRoots[half] = 1
        var j: Int64 = 1
        while (j < half) {
            roots[half + j] = roots[half + j - 1] * root % MOD
            inverseRoots[half + j] = inverseRoots[half + j - 1] * inverseRoot % MOD
            j += 1
        }
        half *= 2
    }

    var answer: Int64 = 0
    let smallLimit: Int64 = if (n < 16) { n } else { 16 }

    // d 较小时，用循环背包维护二项式系数按下标模 d 的和。
    divisor = 1
    while (divisor <= smallLimit) {
        let d = divisor
        let count = n / d
        var current = Array<Int64>(d, { _ => 0 })
        var next = Array<Int64>(d, { _ => 0 })
        current[0] = 1
        var t: Int64 = 1
        while (t <= count) {
            var step: Int64 = 0
            while (step < d) {
                var residue: Int64 = 0
                while (residue < d) {
                    let previous = if (residue == 0) { d - 1 } else { residue - 1 }
                    var value = current[residue] + current[previous]
                    if (value >= MOD) {
                        value -= MOD
                    }
                    next[residue] = value
                    residue += 1
                }
                let temporary = current
                current = next
                next = temporary
                step += 1
            }
            let index = d * t
            let term = scale[index] * h[d] % MOD * current[0] % MOD
            answer += term
            if (answer >= MOD) {
                answer -= MOD
            }
            t += 1
        }
        divisor += 1
    }

    let directLimit: Int64 = 192
    divisor = smallLimit + 1
    while (divisor <= n) {
        let d = divisor
        let count = n / d
        if (count <= directLimit) {
            var t: Int64 = 1
            while (t <= count) {
                var coefficient: Int64 = 0
                var left: Int64 = 0
                while (left * 2 < t) {
                    let right = t - left
                    let product = inverseFact[d * left] * inverseFact[d * right] % MOD
                    var add = product + product
                    if (add >= MOD) {
                        add -= MOD
                    }
                    coefficient += add
                    if (coefficient >= MOD) {
                        coefficient -= MOD
                    }
                    left += 1
                }
                if (left * 2 == t) {
                    let middle = inverseFact[d * left]
                    coefficient += middle * middle % MOD
                    if (coefficient >= MOD) {
                        coefficient -= MOD
                    }
                }
                let index = d * t
                let lacunarySum = fact[index] * coefficient % MOD
                let term = scale[index] * h[d] % MOD * lacunarySum % MOD
                answer += term
                if (answer >= MOD) {
                    answer -= MOD
                }
                t += 1
            }
        } else {
            var transformLength: Int64 = 1
            while (transformLength < count * 2 + 1) {
                transformLength *= 2
            }
            let polynomial = Array<Int64>(transformLength, { _ => 0 })
            var k: Int64 = 0
            while (k <= count) {
                polynomial[k] = inverseFact[d * k]
                k += 1
            }
            forwardNtt(polynomial, roots)
            k = 0
            while (k < transformLength) {
                polynomial[k] = polynomial[k] * polynomial[k] % MOD
                k += 1
            }
            inverseNtt(polynomial, inverseRoots)

            var t: Int64 = 1
            while (t <= count) {
                let index = d * t
                let lacunarySum = fact[index] * polynomial[t] % MOD
                let term = scale[index] * h[d] % MOD * lacunarySum % MOD
                answer += term
                if (answer >= MOD) {
                    answer -= MOD
                }
                t += 1
            }
        }
        divisor += 1
    }

    println(answer)
}
