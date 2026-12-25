# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does every positive integer reach one under the cube root juggler map?

## Original statement

    For a positive integer $x$, put $F(x)=\lfloor\sqrt[3]{x}\rfloor$ if $x$ is even and $F(x)=\lfloor\sqrt[3]{x^4}\rfloor$ if $x$ is odd. Write $F^0(x)=x$ and $F^{k+1}(x)=F^k(F(x))$.
    
    Is it true that for every positive integer $x$ there exists an integer $k\ge0$ with $F^k(x)=1$?

## Source or original work

    James C. McMahon added the conjecture and test range to the OEIS entry he wrote with Vikram Prasad. Prasad introduced the map and supplied the Python code. McMahon supplied the table and Mathematica code. Sudharsan Rajendiran stated the general problem in Lean in Open Math Agents.

## Definitions and assumptions

    At every step use the parity of the current state. For the radicand $r$, the output is the unique integer $y\ge0$ with $y^3\le r<(y+1)^3$. The starting state $1$ already qualifies at step zero.
