# Does every positive integer reach one under the cube root juggler map?

## Original statement

For a positive integer $x$, put $F(x)=\lfloor\sqrt[3]{x}\rfloor$ if $x$ is even and $F(x)=\lfloor\sqrt[3]{x^4}\rfloor$ if $x$ is odd. Write $F^0(x)=x$ and $F^{k+1}(x)=F^k(F(x))$.

Is it true that for every positive integer $x$ there exists an integer $k\ge0$ with $F^k(x)=1$?

## Source or original work

James C. McMahon added the conjecture and test range to the OEIS entry he wrote with Vikram Prasad. Prasad introduced the map and supplied the Python code. McMahon supplied the table and Mathematica code. Sudharsan Rajendiran stated the general problem in Lean in Open Math Agents.

## Definitions and assumptions

At every step use the parity of the current state. For the radicand $r$, the output is the unique integer $y\ge0$ with $y^3\le r<(y+1)^3$. The starting state $1$ already qualifies at step zero.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Time to reach one under the cube-root juggler map

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A383/A383135.seq

Paper 6b2d7bab2bb559634f693c57 / 3 / root

SHA-256: 81c2eb17e8bffd97d5fc1ac51139305bc2ed07e5c211eaf224a9d4ee9a615cb0

OEIS A383135, revision twenty-four, lines five through seven, conjecture in the first sentence of line seven.

%N A383135 a(n) = number of iterations that n requires to reach 1 under the x -> A380891(x) map, or -1 if it never does.
%C A383135 A380891(x) map is If x mod 2 = 0 then a(x) = floor(x^(1/3)) else a(x) = floor(x^(4/3)).
%C A383135 The map x -> A380891(x) is conjectured to eventually reach 1 for all starting x > 0. Tested for x <= 7892481.
