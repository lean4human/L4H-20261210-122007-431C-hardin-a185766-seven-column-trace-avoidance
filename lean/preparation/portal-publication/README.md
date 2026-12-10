# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s seven-column trace-avoidance recurrence (OEIS A185766)

## Original statement

    For each integer $n\ge 1$, let $a(n)$ count the $(n+1)\times 7$ arrays with entries in $\{0,1\}$ such that every horizontally or vertically adjacent pair of contiguous $2\times 2$ blocks has different traces. Here the trace is the integer sum of the top-left and bottom-right entries. Two blocks are adjacent when one is obtained from the other by shifting one position horizontally or vertically.
    
    Prove that for every integer $n>18$ the following equality holds in $\mathbb{Z}$.
    
    $$
    \begin{aligned}
    a(n)={}&a(n-1)+54a(n-2)+60a(n-3)-400a(n-4)\\
          &-155a(n-5)+924a(n-6)-1220a(n-7)-76a(n-8)\\
          &+1725a(n-9)-642a(n-10)-412a(n-11)-88a(n-12)\\
          &+100a(n-13)+40a(n-14).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A185766 (entry dated 3 February 2011), NAME, OFFSET and the sole FORMULA.

## Definitions and assumptions

    The rectangular array has open boundaries. Rows and columns are distinguished by position, so arrays are counted without identifying them under symmetries.
