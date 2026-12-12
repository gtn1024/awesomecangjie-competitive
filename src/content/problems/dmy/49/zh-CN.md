---
title: '[R9A] 六进制'
---

> 数据规模：$1 \le x \le 10^{18}$。

## 思路

反复执行 $x \bmod 6$ 取出最低位、$x / 6$ 去除最低位，得到六进制下从低位到高位的各位数字，最后反向输出。$x = 0$ 时单独输出 $0$。

复杂度：时间 $O(\log x)$，空间 $O(\log x)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
