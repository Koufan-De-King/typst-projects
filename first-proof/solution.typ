#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)
#set par(justify: true)
#show sym.therefore: it => text(2.0em, it)

= Solution 1

$Phi, Sigma, Delta, Omega, Gamma$ ... *Just me testing*

*Required to prove:* For every positive integer $n$, $phi.alt(n) >= sqrt(n/2)$.

---------

let $n = p_1^(a_1) dots.c p_r^(a_r)$ be the prime factorization of $n$, with $a_i >= 1$ $forall$ $i$.

Then, we have:

$phi.alt(n) 
&= p_1^(a_1-1) dots.c p_r^(a_r-1) dot (p_1 -1) ... (p_r - 1)
$

and 

$sqrt(n/2) &= sqrt(1/2 dot p_1^(a_1) dots.c p_r^(a_r)) \
&= sqrt(2)/2 dot p_1^(a_1/2) dots.c p_r^(a_r/2)
$

---------
=== #text(1.2em)[A digression to prove some useful lemmas]
=== Lemma 1
*Claim.* For every integer k greater than 2, we have $k - 1 >= k^(1/2)$.

*Proof.*

$k - 1 >= sqrt(k) \
<=> (k-1)^2 >= sqrt(k)^2, #h(1em) "since" k >= 1 \
<=> k^2 - 2k + 1 >= k \
<=> k^2 - 3k + 1 >= 0 \
<=> k^2 >= 3k - 1 \
"which clearly holds "forall" "k >= 3 \
\
"Now since every step of the proof is an equivalence, the first statement holds for all" k"s for which the last holds" \
therefore
k - 1 >= sqrt(k)," " forall "integers" k > 2
$

=== Lemma 2
*Claim.* For every integer $k$ greater than or equal to 2, we have $k - 1 >= k/2$.

*Proof.* 

$k - 1 &= frac(2k - 2,2) \
&= frac(k,2) + frac(k - 2,2) \
&>= k/2, #h(1em)forall" "k >= 2 
$.

---------

Now let us prove the statement we set out to establish

First, in the trivial case where $n = 1, 
phi.alt(1)=1 > sqrt(1/2)=sqrt(2) / 2$

All other integers can be analyzed in terms of their prime power decomposition and their values for $sqrt(n/2)$ and $phi.alt(n)$ will be of the forms derived previously.

We can then compare each factor in the product of the expression for $sqrt(n/2)$ to one in that of $phi.alt(n)$ in order to establish an inequality between the two.

Comparing $phi.alt(n)$ and $sqrt(n/2)$, we can see that:

- whenever $a_i >= 2$, we have $p_i^(a_i-1) >= p_i^(a_i/2)$ (by lemma 2, $a_i-1 >= a_i/2$ ), \
- when $a_i = 1$, if $p>2$, we have $p_i - 1 >= p_i^(1/2)$ (by lemma 1), \
- and if we get $a_i = 1$ and $p=2$, since it can happen at most one time, we bring in the factor of $sqrt(2)/2$ in the expression for $sqrt(n/2)$ for the comparison---so that $p_i - 1 >= p_i^(1/2) dot (sqrt(2)/2)$ \
  - $"which holds true because when" p=2, "LHS" = 2 - 1 = 1 "and RHS" = sqrt(2) dot sqrt(2) / 2 = 1
  => "LHS" >= "RHS"
    $
\
\*\*\*\*\*\*
\
Since we have shown that $phi.alt(n) >= sqrt(n/2)$ for $n = 1$ and all positive integers with at least one prime factor, we can conclude that the statement holds true for all positive integers.

