---
title: '[R29E] 矩形求和'
---

> 数据规模：$n \le 40$，$Q \le 5 \times 10^5$，$0 \le A_{i,j}, v < 998244353$，查询的行列范围 $0 \le r_1 \le r_2, c_1 \le c_2 < 2^n$。

## 思路

把 $i, j$ 写成二进制后，矩阵元素是逐位贡献的和：

$$M_{i,j} = \sum_{k=0}^{n-1} A_{k,\,2\cdot i_k + j_k}$$

于是矩形 $[r_1, r_2] \times [c_1, c_2]$ 的和可以交换求和顺序：对每个二进制位 $k$，统计矩形内「行第 $k$ 位为 $b_1$、列第 $k$ 位为 $b_2$」的格子数，正好等于 $R_k(b_1) \cdot C_k(b_2)$（行与列的选择互不影响），其中 $R_k(b)$ 是区间 $[r_1, r_2]$ 内第 $k$ 位等于 $b$ 的整数个数，$C_k(b)$ 同理。所以：

$$\text{ans} = \sum_{k=0}^{n-1} \sum_{b_1, b_2 \in \{0,1\}} A_{k,\,2b_1+b_2} \cdot R_k(b_1) \cdot C_k(b_2)$$

**统计第 $k$ 位为 $1$ 的个数**：$[0, X]$ 内第 $k$ 位为 $1$ 的数有

$$\mathrm{cnt}(X, k) = \left\lfloor \frac{X+1}{2^{k+1}} \right\rfloor \cdot 2^k + \max\!\left(0, (X+1) \bmod 2^{k+1} - 2^k\right)$$

即每 $2^{k+1}$ 个一循环，其中后 $2^k$ 个的第 $k$ 位为 $1$。记 $cr_1 = \mathrm{cnt}(r_2,k) - \mathrm{cnt}(r_1-1,k)$，$cr_0 = (r_2 - r_1 + 1) - cr_1$，$cc_1, cc_0$ 同理，则 $R_k(1) = cr_1$，$R_k(0) = cr_0$，列同理。

**展开化简**：把 $cr_0 = \text{len}R - cr_1$、$cc_0 = \text{len}C - cc_1$ 代入原式并整理：

$$\text{ans} = \text{len}R \cdot \text{len}C \cdot \sum_k A_{k,0} + \text{len}R \sum_k (A_{k,1} - A_{k,0}) cc_1 + \text{len}C \sum_k (A_{k,2} - A_{k,0}) cr_1 + \sum_k (A_{k,0} - A_{k,1} - A_{k,2} + A_{k,3}) \cdot cr_1 cc_1$$

这样每个查询只需对每个 $k$ 计算 4 个边界值 $r_2, r_1-1, c_2, c_1-1$ 的 $\mathrm{cnt}$（$O(1)$），再套用维护好的系数即可。修改操作只改变某一层的 $A$，更新该层的三个系数 $w_1, w_2, w_3$ 与总和 $s_0 = \sum_k A_{k,0}$ 即可，$O(1)$。

所有计数不超过 $2^{40}$，用 `Int64` 精确存放；乘法前先取模 $998244353$，中间乘积不超过 $10^{18}$，不会溢出。

## 复杂度

时间 $O(n)$ 预处理 + $O(n)$ 每次操作，空间 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
