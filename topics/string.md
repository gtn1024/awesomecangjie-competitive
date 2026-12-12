# 仓颉字符串与哈希专题

- 专题简介: 围绕仓颉 String 的 UTF-8 底层特性、字节切片 s[i] 与 Rune 数组差异、StringBuilder 拼接及滚动哈希，避开常见 TLE 陷阱。
- 覆盖题数: 41 题
- 难度分布: 入门 21 / 普及 7 / 提高 11 / 省选 / NOI 2
- 涵盖标签: 字符串, 哈希
- 网页版链接: https://competitive.awesomecangjie.com/topics/string/

仓颉中的 `String` 以 UTF-8 字节序列存储，这一点和 C++ `std::string` 表面相似，但下标索引类型和拼接方式有明显差异——写算法题时如果直接照搬脚本语言习惯，很容易在大量拼接或字符遍历上超时。

## 仓颉字符串实现要点

- **纯 ASCII 题直接按字节下标处理**：竞赛输入几乎都是纯 ASCII 字符，此时 `s[i]` 返回 `UInt8`（可直接转 `Int64(s[i]) - Int64(b'a')` 或与 `b'0'` 比较），访问复杂度为 $O(1)$，比 `s.toRuneArray()` 更快、更省内存。
- **需要修改字符时转为数组**：`String` 本身不可变，若题目要频繁单点修改字符，先用 `s.toArray()` 取出 `Array<Byte>`（或 `toRuneArray()`），操作完再用 `String.fromUtf8` 还原输出。
- **高效拼接长输出**：循环里切忌用 `res += ch` 反复拼接字符串（会导致 $O(n^2)$ 拷贝），应导入 `std.collection.*` 或用 `StringBuilder` 的 `append` 累积后一次性 `toString()`。
- **多项式滚动哈希**：预处理 `base` 次幂表 `pw` 与前缀哈希表 `h`，使用双模数（如 `1000000007` 与 `1000000009`）即可在 $O(1)$ 内安全比较任意子串是否相等。

## 常见踩坑

1. **`s.size` 是字节长度**：在含中文或特殊 Unicode 字符的场景下，`s.size` 返回 UTF-8 字节数而非字符数，只有纯 ASCII 串才等于字符个数。
2. **输入行尾空白**：从 `readln()` 读到的字符串通常不含 `\n`，但个别评测数据若带 `\r`（CRLF），在按字节比较长度或字符前注意用 `.trimAscii()` 清理。
3. **哈希碰撞与溢出**：计算 `(h[r] - h[l - 1] * pw[r - l + 1]) % MOD` 时记得补正余数，避免负哈希值误判。

## 精选代表题

- [代码源 #31 [R6A] wow](https://competitive.awesomecangjie.com/dmy/solution/31.md) (入门): 轻量字符串入门题，适合对比仓颉字节下标与字符遍历的写法。
- [代码源 #45 [R8C] 点名](https://competitive.awesomecangjie.com/dmy/solution/45.md) (普及-): 字符串计数与频次统计范例。
- [代码源 #310 [R50B]字符串拼接](https://competitive.awesomecangjie.com/dmy/solution/310.md) (普及): 结合 `HashMap<UInt8, Int64>` 与 `s[0]` 字节索引高效还原拼接顺序。
- [代码源 #207 [R34D]完美字符串](https://competitive.awesomecangjie.com/dmy/solution/207.md) (提高): 前缀和与字符串哈希综合应用，示范区间相等性 $O(1)$ 判定。

## 分组题单

### 字符串哈希与匹配 (5)

多项式滚动哈希、前缀哈希切片对比与模式串匹配。

- [代码源 #104 [R18B]项链](https://competitive.awesomecangjie.com/dmy/solution/104.md) (入门 · 模拟/哈希)
- [代码源 #310 [R50B]字符串拼接](https://competitive.awesomecangjie.com/dmy/solution/310.md) (普及 · 字符串/哈希)
- [代码源 #171 [R28D]树上路径](https://competitive.awesomecangjie.com/dmy/solution/171.md) (提高 · 树/DFS/哈希)
- [代码源 #207 [R34D]完美字符串](https://competitive.awesomecangjie.com/dmy/solution/207.md) (提高 · 前缀和/哈希)
- [代码源 #526 [R82D] 控制](https://competitive.awesomecangjie.com/dmy/solution/526.md) (提高 · 计数/哈希)

### 字符串处理与计数 (36)

ASCII 字节流扫描、字符频次统计与子串构造问题。

- [代码源 #31 [R6A] wow](https://competitive.awesomecangjie.com/dmy/solution/31.md) (入门 · 字符串)
- [代码源 #79 [R14A] 感叹句!](https://competitive.awesomecangjie.com/dmy/solution/79.md) (入门 · 字符串)
- [代码源 #148 [R25A]小Z老师的拼数游戏0](https://competitive.awesomecangjie.com/dmy/solution/148.md) (入门/普及- · 模拟/字符串)
- [代码源 #161 [R27A]3^3](https://competitive.awesomecangjie.com/dmy/solution/161.md) (入门 · 模拟/字符串)
- [代码源 #210 [R35A]','变'.'](https://competitive.awesomecangjie.com/dmy/solution/210.md) (入门 · 字符串)
- [代码源 #222 [R37A]电话簿](https://competitive.awesomecangjie.com/dmy/solution/222.md) (入门 · 字符串/模拟)
- [代码源 #257 [R42B]前导0](https://competitive.awesomecangjie.com/dmy/solution/257.md) (入门 · 字符串/模拟)
- [代码源 #289 [R47A]三数二母串](https://competitive.awesomecangjie.com/dmy/solution/289.md) (入门 · 字符串/模拟)
- [代码源 #323 [R52B] RE](https://competitive.awesomecangjie.com/dmy/solution/323.md) (入门 · 模拟/字符串)
- [代码源 #325 [R52D] RECA](https://competitive.awesomecangjie.com/dmy/solution/325.md) (入门 · 滑动窗口/字符串)
- [代码源 #334 [R54A]制作人员](https://competitive.awesomecangjie.com/dmy/solution/334.md) (入门 · 字符串)
- [代码源 #335 [R54B]身份证号](https://competitive.awesomecangjie.com/dmy/solution/335.md) (入门 · 字符串/模拟)
- [代码源 #366 [R59A] 好串](https://competitive.awesomecangjie.com/dmy/solution/366.md) (入门 · 字符串)
- [代码源 #386 [R62B] 字符串判断](https://competitive.awesomecangjie.com/dmy/solution/386.md) (入门 · 字符串)
- [代码源 #422 [R68B] 插入图片](https://competitive.awesomecangjie.com/dmy/solution/422.md) (入门 · 字符串)
- [代码源 #457 [R74A] 这一场的标题很长](https://competitive.awesomecangjie.com/dmy/solution/457.md) (入门 · 字符串/模拟)
- [代码源 #458 [R74B] 字符队列整理](https://competitive.awesomecangjie.com/dmy/solution/458.md) (入门 · 枚举/模拟/字符串)
- [代码源 #464 [R75B] 串移位](https://competitive.awesomecangjie.com/dmy/solution/464.md) (入门 · 字符串/模拟)
- [代码源 #481 [R78A] 删除字符](https://competitive.awesomecangjie.com/dmy/solution/481.md) (入门 · 模拟/字符串)
- [代码源 #520 [R81B] 文件同步](https://competitive.awesomecangjie.com/dmy/solution/520.md) (入门 · 字符串/模拟)
- [代码源 #45 [R8C] 点名](https://competitive.awesomecangjie.com/dmy/solution/45.md) (普及- · 计数/字符串)
- [代码源 #123 [R21B]字符字数](https://competitive.awesomecangjie.com/dmy/solution/123.md) (普及+ · 模拟/字符串)
- [代码源 #136 [R23A]新的进制数](https://competitive.awesomecangjie.com/dmy/solution/136.md) (普及- · 模拟/字符串)
- [代码源 #304 [R49B]减法](https://competitive.awesomecangjie.com/dmy/solution/304.md) (普及 · 大整数/字符串)
- [代码源 #437 [R70E] 裁决](https://competitive.awesomecangjie.com/dmy/solution/437.md) (普及/提高- · 数学/字符串)
- [代码源 #483 [R78C] 删除字符2](https://competitive.awesomecangjie.com/dmy/solution/483.md) (普及- · 枚举/字符串)
- [代码源 #111 [R19C]字符串操作](https://competitive.awesomecangjie.com/dmy/solution/111.md) (提高 · 模拟/字符串)
- [代码源 #133 [R22E]相似对数](https://competitive.awesomecangjie.com/dmy/solution/133.md) (提高 · 字符串/最小表示)
- [代码源 #140 [R23E]第k小子序列](https://competitive.awesomecangjie.com/dmy/solution/140.md) (提高 · 字符串/动态规划/贪心)
- [代码源 #172 [R28E]最多好串](https://competitive.awesomecangjie.com/dmy/solution/172.md) (提高 · 字符串/枚举/差分)
- [代码源 #209 [R34F] 子串数量](https://competitive.awesomecangjie.com/dmy/solution/209.md) (提高+ · 字符串/线段树/树状数组)
- [代码源 #574 书签](https://competitive.awesomecangjie.com/dmy/solution/574.md) (提高 · 字符串/枚举/后缀和)
- [代码源 #624 字盘](https://competitive.awesomecangjie.com/dmy/solution/624.md) (提高 · 组合计数/字符串)
- [代码源 #630 [R87D]字符串修改](https://competitive.awesomecangjie.com/dmy/solution/630.md) (提高 · 字符串/模拟)
- [代码源 #511 [R80F] 标签](https://competitive.awesomecangjie.com/dmy/solution/511.md) (提高+/省选- · 字符串/计数)
- [代码源 #518 [R81G] 展板](https://competitive.awesomecangjie.com/dmy/solution/518.md) (提高+/省选- · 字符串/数论/平衡树)
