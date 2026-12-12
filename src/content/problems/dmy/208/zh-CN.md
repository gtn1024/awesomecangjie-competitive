---
title: '[R34E] 整数数组'
---

> 数据规模：$0 \le m \le \min(n, 300)$，$0 \le r \le 300$，$1 \le n, k \le 5 \times 10^6$，$1 \le w_i \le 300$。

## 思路

把数组拆成前 $m$ 个（带上限 $w_i$）与后 $n-m$ 个两部分。设前 $m$ 个元素的和为 $S_1$，后 $n-m$ 个元素的和为 $S_2 = k - S_1$。

**后段的方案数** $g(S_2)$：后 $n-m$ 个位置中恰有 $j$ 个正数（$0 \le j \le r$）时，先选位置有 $\binom{n-m}{j}$ 种，再把 $S_2$ 拆成 $j$ 个正整数有 $\binom{S_2-1}{j-1}$ 种（$j = 0$ 时仅 $S_2 = 0$ 有 1 种）。因此

$$g(S_2) = \sum_{j=0}^{\min(r, S_2)} \binom{n-m}{j}\binom{S_2-1}{j-1}$$

**前段的方案数** $f(S_1)$：对每个 $w_i$ 做分组背包，用前缀和把单次转移优化到 $O(1)$。$\sum w_i \le 90000$，故 $S_1 \le cap = \min(\sum w_i, k) \le 90000$。

答案为 $\sum_{S_1=0}^{cap} f(S_1) \cdot g(k - S_1)$。难点是 $S_2 = k - S_1$ 可以大到 $5 \times 10^6$，不能对每个 $S_2$ 都 $O(r)$ 重算。注意到需要的是**连续的** $S_2$ 区间 $[k - cap, k]$，可以用增量递推：

记 $B_j(S) = \binom{S-1}{j-1}$，由帕斯卡恒等式有

$$B_j(S-1) = B_j(S) - B_{j-1}(S-1)$$

再记 $D_d(S) = \sum_{j=1}^{r-d} \binom{n-m}{j+d} B_j(S)$，则 $g(S) = D_0(S)$，并且

$$D_d(S-1) = D_d(S) - D_{d+1}(S-1)$$

于是从 $S_2 = k$ 出发，每次 $O(r)$ 更新整个 $D$ 数组即可得到下一个 $g$ 值；$g(0) = 1$ 单独处理。

组合数 $\binom{n-m}{j}$（$j \le 300$）用递推 $\binom{N}{j+1} = \binom{N}{j} \cdot \frac{N-j}{j+1}$ 配合逆元表预处理，初始的 $B_j(k) = \binom{k-1}{j-1}$ 同理。

## 复杂度

时间 $O(m \cdot \sum w_i + r \cdot cap) \approx O(300 \times 90000 \times 2)$，空间 $O(\sum w_i + r)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
