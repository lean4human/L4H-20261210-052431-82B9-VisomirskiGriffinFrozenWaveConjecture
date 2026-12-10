# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Visomirski–Griffin frozen-wave conjecture at the simulated bias and diffusion

## Original statement

    Fix the bias $a=-1/2$ and diffusion coefficient $D=1/100$, as in the six- and eight-species simulations. For every integer $n\ge 2$, consider the one-dimensional spatial replicator on the $2\pi$-periodic circle with $2n$ species.
    $$
    \partial_t u_i=u_i\big((Au)_i-u^{\mathsf T}Au\big)+D\,\partial_x^2 u_i.
    $$
    Species are numbered $1,\ldots,2n$ cyclically. The only nonzero entries in row $i$ of $A$ are $A_{i,i-1}=1+a$ and $A_{i,i+1}=-1$, with cyclic indices. Set
    $$
    u_i(x,0)=
    \begin{cases}
    (1+\sin x)/(2n),& i\text{ odd},\\
    (1-\sin x)/(2n),& i\text{ even}.
    \end{cases}
    $$
    The conjecture in this setting asserts that for each such $n$ there are a global classical solution $u$ with these data and a twice continuously differentiable $2\pi$-periodic stationary profile $v$ that varies in space for at least one species. Stationarity means
    $$
    v_i\big((Av)_i-v^{\mathsf T}Av\big)+D\,v_i''=0
    $$
    for each species at every point. The convergence is understood componentwise in squared $L^2$ distance.
    $$
    \lim_{t\to\infty}\int_{-\pi}^{\pi}|u_i(x,t)-v_i(x)|^2\,dx=0
    \qquad (i=1,\ldots,2n).
    $$

## Source or original work

    Matthew Visomirski and Christopher Griffin, Coherent Structures and Travelling Waves in Spatial Replicators from a Biased Volterra Lattice, arXiv:2601.06314v1 (9 January 2026). §4.2, Conjecture 2, p. 19, Eq. (23). The model is Eq. (6) in §3, p. 10, with the matrix from §2, pp. 4–5. The fixed parameters are those of §4.2, p. 18, Figs. 10–11. The periodic interval is given in §4.3, p. 19.

## Definitions and assumptions

    The values of $u(\cdot,t)$ and $v$ are species proportions pointwise in the unit simplex $\Delta_{2n-1}$, so the components are nonnegative and sum to one. A classical solution is jointly continuous for $t\ge 0$, periodic in $x$, and has jointly continuous derivatives $\partial_t u_i$, $\partial_x u_i$, and $\partial_x^2u_i$ for $t>0$, where the equation is imposed.
