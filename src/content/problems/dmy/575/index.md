---
oj: dmy
pid: '575'
title: '[R85A]画框'
difficulty: 普及
tags:
  - 数学
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1 \le H, W, h, w \le 1000$。

## 思路

照片只有两种摆放方向：原方向（高 $h$、宽 $w$）和旋转 $90^\circ$（高 $w$、宽 $h$）。对每种方向分别判断即可。

设照片当前的高为 $ph$、宽为 $pw$。上、下留白相等且都是正整数，即留白为 $\dfrac{H-ph}{2}\ge 1$，这要求 $H-ph$ 是不小于 $2$ 的偶数；同理左、右方向要求 $W-pw$ 是不小于 $2$ 的偶数。两种方向中只要有一种同时满足这两个条件，输出 `Yes`，否则输出 `No`。

## 复杂度

$O(1)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

func ok(H: Int64, W: Int64, ph: Int64, pw: Int64): Bool {
    return ph + 2 <= H && pw + 2 <= W && (H - ph) % 2 == 0 && (W - pw) % 2 == 0
}

main() {
    let reader = getStdIn()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let H = a[0]
    let W = a[1]
    let h = a[2]
    let w = a[3]
    if (ok(H, W, h, w) || ok(H, W, w, h)) {
        println("Yes")
    } else {
        println("No")
    }
}
```

</details>
