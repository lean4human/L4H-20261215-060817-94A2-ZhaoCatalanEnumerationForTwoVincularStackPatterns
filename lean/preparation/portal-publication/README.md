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
