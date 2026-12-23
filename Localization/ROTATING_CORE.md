# An unforced rotating matter core in the nonlinear C19 system

**Status:** Analytic existence proof for the native nonlinear equations. Lean
checks the [exact rotating-phase reduction](C19RotatingSector.lean), the
[nonlinear matter tail with varying χ](C19NonlinearTail.lean), and the
[trial-energy arithmetic, frequency bounds and χ maximum sign test](C19RotatingCoreCertificate.lean).
Lean does not yet check the finite-dimensional minimization or the
infinite-lattice compactness argument below. The [Combes–Thomas module](C19CombesThomas.lean)
proves a separate conditional finite-patch result for the linearized matter field
and supplies the lattice distance lemmas reused by the nonlinear tail proof.

## Statement

For the Paper 045 v40.5 action used in this repository, with χ₀ = κ = 19 and B = 1,
the exact centered time update at step h = 1/19 admits a nonzero solution on ℤ³ of the form
\[
\chi_i^n=a_i e_1,\qquad \Psi_i^n=p_i e^{-in\Omega}e_2 .
\]
Here \(e_1,e_2\) are orthogonal real unit vectors, \(9<a_i<19\), \(a_i\to19\)
at spatial infinity, and \(p_i>0\) decays exponentially. In model units,
\(81<\lambda=2(1-\cos\Omega)/h^2<317<361\); choose the positive branch
\(0<\Omega<\pi/3\). The same profiles give an exact continuous-time solution
with frequency \(\sqrt\lambda\). No external boundary field, defect potential,
or force is inserted. The profile is prepared rather than assumed to form dynamically.

## 1. Reduce the full equations without linearizing

For the native offsets define the positive Laplacian
\(Lf(i)=2\sum_n w_n(f_i-f_{i+n})\); the weights of the six faces and twelve edges
are 2 and 1 respectively, so the weighted row sum is 48. Write \(v_i=a_i p_i\) and
\(w(y)=3(y-361)^5/19^8\). In the ansatz the area vector is
\(W_i^n=v_i e^{-in\Omega}e_3\). Its area force is parallel to \(e_2\) in the Ψ
equation and parallel to \(e_1\) in the χ equation. The uniform phase cancels
in the χ force via the conjugate of Ψ, leaving χ static. In the Ψ equation,
the centered second time difference divided by \(h^2\) multiplies the field
by \(-\lambda\). The exact amplitude equations are therefore
\[
(a_i^2+p_i^2)p_i+\frac{a_i}{361} Lv(i)=\lambda p_i,\qquad
La(i)+a_i[p_i^2+w(a_i^2)]+\frac{p_i}{361}Lv(i)=0. \tag{1}
\]
Conversely, (1) and the phase relation give the full two-field update for every
integer frame. For continuous time replace the phase per frame by
\(e^{-i\sqrt\lambda t}\).

## 2. Obtain (1) by minimizing the existing stored energy

Take periodic cubic tori of side length at least 5, increasing without bound.
For real amplitude arrays \(a,p\), let \(\sum_{i,n}\) count each bond in both directions:
\[
\begin{aligned}
H(a)&=\sum_i\frac{(a_i^2-361)^6}{4\,19^8}
      +\frac12\sum_{i,n} w_n(a_i-a_{i+n})^2,\\
K(a,p)&=\sum_i a_i^2 p_i^2
      +\frac1{361}\sum_{i,n} w_n(v_i-v_{i+n})^2,\qquad
Q(p)=\sum_i p_i^4,\\
U(a,p)&=H(a)+K(a,p)/2+Q(p)/4 .
\end{aligned}
\]
This is the original stored energy on the ansatz. Minimize \(U\) on the
constraint \(\sum_i p_i^2=N=32\). The sphere in \(p\) is compact and the
onsite well makes every energy sublevel in \(a\) bounded, so a minimum is
attained. Replacing \(a,p\) by their entrywise absolute values preserves
all onsite terms and cannot increase either bond term, so choose a
nonnegative minimizing pair. It is a minimum on the original real domain,
not on an orthant with additional constraints. Differentiating \(U\) in \(a\)
and using the multiplier for \(\tfrac12\sum_i p_i^2\) in \(p\) gives (1).
This uses the constraint to find a profile, not to alter its time evolution.

The trial with \(a=15,\ p=\sqrt{32}\) at one site and \(a=19,\ p=0\) elsewhere
has
\[
U_{\rm trial}=\frac{136^6}{4\,19^8}+24\cdot16+
 \frac{225\cdot32}{2}+\frac{24\cdot225\cdot32}{361}+\frac{32^2}{4}
 <4812.
\]
Each single-site bond cost includes both directed incidences; the coefficient
24 is the sum of weights on outgoing bonds. The trial entry 15 and the norm
32 select an energy comparison and a preparation; they do not change the
field equations or require the minimizer to have a specified central amplitude.

Multiplying the matter equation by \(p_i\) and summing gives
\(\lambda N=K+Q=2(U-H)+Q/2\). Since \(Q\le N^2\), we have
\(\lambda<2\cdot4812/32+16=316.75<317\), and
\(\lambda\ge \min_i a_i^2\). The well term alone at \(a=9\) exceeds 4812,
so all \(a_i>9\). More precisely there is a uniform margin above 9,
because the inequality at 9 is strict and the well is continuous and
decreasing for \(0\le a\le19\).

## 3. Pass to a nonzero finite-energy infinite-lattice solution

At a minimum of \(a\), \(La\le0\) and \(Lv\le48a_i p_i\), since all
neighboring products \(v\) are nonnegative. Equation (1) therefore gives
\[
p_i^2\ge \frac{-w(a_i^2)}{1+48/361}
       \ge \frac{-w(317)}{1+48/361}>0.
\]
Here \(a_i^2\le\lambda<317\) and \(w\) is increasing. This lower bound
prevents the core from vanishing when the torus grows.

Translate each torus so this site is its origin. Periodically lift the
profiles to ℤ³. The per-site well bound and the norm constraint uniformly
bound \(a,p\); the multipliers are uniformly bounded as well. First pass to a
convergent subsequence of multipliers, then use diagonal subsequence extraction
over the countable lattice for both fields. Every fixed finite stencil
eventually fits in an injective lift of the torus. Its equations pass to
the limit by continuity, so (1) holds at every site with the limiting multiplier.
The limiting multiplier is at most 316.75, hence still strictly below 317.

For every finite collection of sites and directed bonds, the sum of the
corresponding nonnegative limiting terms in \(U\) is at most 4812 by the same
finite-radius argument. Taking the supremum of finite sums gives finite
stored energy. Similarly \(0<\sum_i p_i^2\le32\); the argument does not prove
that exactly 32 survives. Summability of the onsite well and the uniform
positive lower bound on \(a\) imply \(a_i\to19\) at infinity. At a site with
\(p_i=0\), the first equation of (1) implies \(Lv(i)=0\); nonnegative neighbor
values of \(v\) then all vanish. Connectivity would make the entire profile
zero, contradicting the bound at the origin. Thus \(p_i>0\) at all sites.

## 4. The matter tail decays and χ approaches 19 from below

For clarity, \(L\) already includes the factor of two. Divide the matter
equation by \(a_i\) and multiply by 361 to get
\[
(48+q_i)v_i=2\sum_n w_n v_{i+n},\qquad
q_i=361\,\frac{a_i^2+p_i^2-\lambda}{a_i^2}.
\]
Outside the finite nonempty set \(D=\{i:a_i^2<336\}\),
\(q_i\ge361(1-317/336)>20\). Hence each \(v_i\) there is at most
\(12/17\) times the maximum of its neighbors. For graph distance \(d=d_{C19}(i,D)\),
all paths of length less than \(d\) starting at \(i\) stay outside \(D\).
Iterating the inequality \(d\) times gives \(v_i\le\|v\|_\infty(12/17)^d\),
and \(p_i\le(\|v\|_\infty/9)(12/17)^d\). This is an upper envelope,
not a claim that each bond reduces the actual amplitude by that ratio.

Eliminating \(Lv\) from the χ equation in (1) yields
\[
La(i)+a_i w(a_i^2)+\frac{p_i^2(\lambda-p_i^2)}{a_i}=0 .
\]
The last term is strictly positive since \(p_i>0,\ p_i^2\le32\), and
\(\lambda>81\). At a maximum with \(a_i\ge19\), both other terms are
nonnegative, a contradiction. If a site exceeds 19, the convergence
\(a_i\to19\) forces a maximum above 19 to be attained; after ruling that
out, any site equal to 19 would be a maximum. Thus \(a_i<19\) at each
finite site. This establishes the sign of the χ dent, **not** an exponential
or inverse-distance law for the dent.

## Scope

The result is a standing, infinite-lattice solution. It does not establish
stability under perturbations, spontaneous formation, mobility, an exactly
preserved limiting norm of 32, spin, or identification with a physical
electron. The analytic tail bound here uses a direct maximum argument on
the actual variable-background equations; it does not assume the flat
exterior of the earlier Lean theorem. A full Lean existence formalization still needs the finite-torus minimization,
its variational identity, and the diagonal limit. The verified nonlinear tail
does not require that existence step: it applies to any profile satisfying its stated
native-update, boundedness and exterior recovery hypotheses.
