#set page(paper: "a4", margin: 2.5cm)
#set text(size: 11pt)
#set par(justify: true)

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
&= 1/2 dot p_1^(a_1/2) dots.c p_r^(a_r/2)
$

=== Lemmas
=== Lemma 1
*Claim.* For every integer k greater than 2, we have $k - 1 >= k^(1/2)$.

*Proof.* 
$k - 1 >= sqrt(k) \
<=> (k-1)^2 >= sqrt(k)^2, #h(1em) "since" k >= 1 \
<=> k^2 - 2k + 1 
$

=== Lemma 2
*Claim.* For every integer $k$ greater than or equal to 2, we have $k - 1 >= k/2$.

*Proof.* 

$k - 1 &= frac(2k - 2,2) \
&= k + (k - 2) \
&>= k, #h(1em) forall k >= 2 
$.




Now comparing $phi.alt(n)$ and $sqrt(n/2)$, we can see that:

whenever $a_i >= 2$, we have $p_i^(a_i-1) >= p_i^(a_i/2)$, and whenever $a_i = 1$, we have $p_i - 1 >= p_i^(1/2)$ for all primes $p_i$.

