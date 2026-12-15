# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Catalan enumeration for the stack avoiding both vincular patterns 1-23 and 2-13

## Original statement

    Prove or disprove Zhao’s conjecture that for every integer $n\ge 1$,
    
    $$\left|\operatorname{Sort}_n\!\left(\mathrm{SC}_{1\underline{23},\,2\underline{13}}\right)\right|=C_n=\frac{1}{n+1}\binom{2n}{n}.$$

## Source or original work

    William Zhao, Stack-Sorting with Stacks Avoiding Vincular Patterns, arXiv:2410.17057v1, 19 October 2024. Section 5, Table 4, first pair in the Catalan row and the conjecture sentence below the table, printed and PDF page 21.

## Definitions and assumptions

    Write $S_n$ for the permutations of $\{1,\ldots,n\}$ in one-line notation. In a stack word $w$, read from top to bottom, an occurrence of $1\underline{23}$ has indices $i<j<j+1$ and values $w_i<w_j<w_{j+1}$. An occurrence of $2\underline{13}$ has the same index condition and values $w_j<w_i<w_{j+1}$. The two underlined positions are adjacent.
    
    The right-greedy map $\mathrm{SC}_{1\underline{23},\,2\underline{13}}$ starts with an empty stack and reads the input from left to right. Push the next input entry if the resulting stack avoids both patterns. Otherwise pop the stack top to the output and retry the same input entry. When the input is exhausted, pop the remaining stack to the output.
    
    The sorting class $\operatorname{Sort}_n$ consists of the inputs in $S_n$ whose output avoids classical $231$. A classical $231$ occurrence in an output word $v$ has indices $i<j<k$ with $v_k<v_i<v_j$. This output condition is equivalent to sorting to the identity by following the first map with West’s stack-sorting map. The Catalan numbers are indexed by OEIS A000108, and the conjecture takes its terms from $C_1=1$.

## Source attribution

Authors: William Zhao

Location: Section 5, Table 4, first pair in the Catalan row and the conjecture sentence immediately below Table 4, printed and PDF page 21.

William Zhao conjectured the vincular enumeration on p. 21 of arXiv:2410.17057v1. Baril, Cerbai, Khalil and Vajnovszki (arXiv:2004.01812v2, Theorem 2) and Katalin Berlow (arXiv:2008.01164v2, Corollary 1.7) prove the classical {123,213} enumeration. The independent review proves that joint last-two adjacency avoidance gives the same first stack on every input. Knuth identifies classical 231 avoidance for the second stack. OEIS A000108 identifies the Catalan sequence.

Previous manuscript commit: `becebb4cfc445c9b731344ed9d83fcb68892e603`

## 中文题名

同时规避纽带模式 1-23 和 2-13 的栈的 Catalan 枚举

## 中文题面

证明或否证 Zhao 的猜想：对每个整数 $n\ge 1$，有

$$\left|\operatorname{Sort}_n\!\left(\mathrm{SC}_{1\underline{23},\,2\underline{13}}\right)\right|=C_n=\frac{1}{n+1}\binom{2n}{n}.$$

## 中文假设

以 $S_n$ 表示 $\{1,\ldots,n\}$ 上采用一行记法的排列集合。将栈中各项从栈顶向栈底读为字 $w$。模式 $1\underline{23}$ 的一次出现由位置 $i<j<j+1$ 给出，其值满足 $w_i<w_j<w_{j+1}$。模式 $2\underline{13}$ 的位置条件相同，其值满足 $w_j<w_i<w_{j+1}$。两处下划线都要求相应的后两位相邻。

右贪心映射 $\mathrm{SC}_{1\underline{23},\,2\underline{13}}$ 从空栈开始，从左到右读取输入。如果压入下一项后栈同时规避这两个模式，就压入该项。否则将栈顶弹出并接到输出末尾，再尝试压入同一项。输入耗尽后，依次弹出栈中余项并接到输出末尾。

排序类 $\operatorname{Sort}_n$ 由 $S_n$ 中输出规避经典模式 $231$ 的输入组成。输出字 $v$ 中经典 $231$ 的一次出现由位置 $i<j<k$ 给出，其值满足 $v_k<v_i<v_j$。该输出条件等价于再施加 West 栈排序映射后得到恒等排列。Catalan 数对应 OEIS A000108，本猜想从 $C_1=1$ 起取值。

## 中文来源说明

William Zhao，《Stack-Sorting with Stacks Avoiding Vincular Patterns》，arXiv:2410.17057v1，2024 年 10 月 19 日。第 5 节表 4 的 Catalan 数行首项及表后猜想句，印刷页码和 PDF 页码均为第 21 页。
