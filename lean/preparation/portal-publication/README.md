# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Direct descent bijection between natural labelings (Elizalde–Striker, Problem 5.2)

## Original statement

    Let $P$ be a finite poset with $n$ elements and let $\omega,\omega'$ be two natural labelings of $P$. For a linear extension $\tau$, let $\operatorname{des}_{\omega}(\tau)$ be the number of indices $1\le i<n$ with $\omega(\tau^{-1}(i))>\omega(\tau^{-1}(i+1))$.
    
    Construct a direct bijection $\Phi_{\omega,\omega'}$ from the linear extensions of $P$ to themselves such that every linear extension $\tau$ satisfies
    $$\operatorname{des}_{\omega'}(\Phi_{\omega,\omega'}(\tau))=\operatorname{des}_{\omega}(\tau).$$

## Source or original work

    Sergi Elizalde and Jessica Striker, Rowmotion on standard Young tableaux via chutes and ladders, arXiv:2611.41758v1 (30 November 2026), DOI 10.48550/arXiv.2611.41758. Section 5.2, Problem 5.2, printed and PDF p. 25. Definitions of natural labeling, linear extension, and descent positions on p. 24.

## Definitions and assumptions

    Both natural labelings and linear extensions are order-preserving bijections from $P$ to the chain $\{1,\ldots,n\}$. The poset is arbitrary and the two labelings are prescribed. When $n\le 1$ the set of descent positions is empty.
