---
oj: dmy
pid: '584'
title: 没被写下的数
difficulty: 普及
tags:
  - 二分
---

> 数据规模：$1 \le N, Q \le 10^5$，$1 \le A_1 < A_2 < \cdots < A_N \le 10^{18}$，$1 \le K \le 10^{18}$。

## 思路

设 $g(x)$ 表示不超过 $x$ 的正整数中没被写下的数的个数。由于 $A$ 严格递增，不超过 $x$ 的已写下的数恰好是 $A$ 的一段前缀，因此：

$$g(x) = x - \#\{i \mid A_i \le x\}$$

若答案是 $x$，则 $g(x) = K$ 且 $x$ 不在 $A$ 中。观察到如果第 $K$ 个缺失数落在 $A_i$ 之前，那么在它之前恰好有 $i$ 个数被写下，所以答案就是 $K + i$。于是只需找到最小的下标 $i$（从 $0$ 开始计数），使得：

$$A_i - (i + 1) \ge K$$

其中 $A_i - (i+1)$ 表示严格小于 $A_i$ 的缺失数个数。上式说明第 $K$ 个缺失数不超过 $A_i$ 之前的缺失数范围内，答案为 $K + i$。若对所有 $i$ 都不满足（二分结果 $i = N$），说明第 $K$ 个缺失数在所有已写下的数之后，答案为 $K + N$。

条件 $A_i - (i+1) \ge K$ 关于 $i$ 单调（$A$ 严格递增，$A_i - (i+1)$ 单调不降），因此对每个询问在 $A$ 上二分即可。

## 复杂度

预处理 $O(N)$，每次询问 $O(\log N)$，总复杂度 $O(N + Q \log N)$，空间 $O(N)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let q = first[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    for (_ in 0..q) {
        let k = Int64.parse(reader.readln().getOrThrow())
        // 找最小的 i（0 开始），使得 a[i] - (i + 1) >= k
        var lo: Int64 = 0
        var hi: Int64 = n // hi = n 表示所有 a[i] - (i+1) < k
        while (lo < hi) {
            let mid = lo + (hi - lo) / 2
            if (a[mid] - (mid + 1) >= k) {
                hi = mid
            } else {
                lo = mid + 1
            }
        }
        // 缺失数 = k + 已写下且 <= 答案的个数 = k + lo
        println(k + lo)
    }
}
```

</details>
