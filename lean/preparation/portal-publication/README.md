# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fernando–Kousik Question 6.3 on the companion half-extension permutation family

## Original statement

    For $n=1+(q-1)q^m+(q-1)q^e$, the displayed polynomial is $g_{n,q}=S_{m+1}^{q^m}+S_e+S_e(S_m^{q^m})^{q-1}$. Prove that its evaluation permutes all of $K$ exactly when either $q=4$ and $4\mid e$, or $q>4$, $e=4$, $h\not\equiv 3\pmod 4$ and the determinant test below holds.
    
    In $R=\mathbb F_2[X]/(P)$ with $P=X^{q^2}+X+1$, $b=(X+1)^{q-1}$, $a=X^q+b+b^q$, put $c=a+a^{q^2}$. The determinant test requires $c$ to be a unit and the following $q^2\times q^2$ matrix to have determinant one in $\mathbb F_2$. Column $j$ is the coefficient vector of $w^j\bmod P$ for $0\le j<q^2$ in the basis $1,X,\ldots,X^{q^2-1}$, where $w=ac^{-1}$.

## Source or original work

    Neranga Fernando and Bhitali Kousik, A further study of the Hou polynomial over finite fields, arXiv:2606.01037v1, 31 May 2026. Section 6, Question 6.3, printed and PDF page 17, the companion half-extension family.

## Definitions and assumptions

    Let $h,e$ be integers with $h\ge 2$ and $e>0$ even. Set $q=2^h$ and $m=e/2$, and let $K$ be any field with $q^e$ elements. Put $S_j(X)=\sum_{i=0}^{j-1}X^{q^i}$ for $j\ge 0$.
