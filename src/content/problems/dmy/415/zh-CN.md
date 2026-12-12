---
title: '[R67A] 贴纸'
---

> 数据规模：$0 \le a \le 10$，$0 \le b \le 10$。

## 思路

一页最多 10 张，判断 $a + b \le 10$ 是否成立，成立输出 `Yes`，否则输出 `No`。

复杂度：时间 $O(1)$，空间 $O(1)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>

要点：

- 判断条件与题目描述一致，直接比较总数与容量。
