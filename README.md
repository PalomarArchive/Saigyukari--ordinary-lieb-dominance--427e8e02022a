# Ordinary permanental dominance and equality

[Junkun Huang](https://orcid.org/0009-0006-8411-6335) · [Mathematical manuscript](https://github.com/Saigyukari/ordinary-lieb-dominance/blob/8dd3cab914ef900a43c5a4c3ccfb039dfaf1216d/exchange_and_dilution.pdf) · [Physics companion](https://github.com/Saigyukari/ordinary-lieb-dominance/blob/8dd3cab914ef900a43c5a4c3ccfb039dfaf1216d/physics_of_dilution.pdf)

For a complex Hermitian positive semidefinite matrix $A$ of any finite order $n$ and every irreducible complex character $\chi$ of $S_n$, the normalized immanant satisfies

$$
\frac{1}{\chi(1)}\sum_{\sigma\in S_n}\chi(\sigma)\prod_i A_{i,\sigma(i)}
\le \sum_{\sigma\in S_n}\prod_i A_{i,\sigma(i)} = \operatorname{per} A .
$$

The order on complex numbers says the difference is real and nonnegative. For the character of **any nonzero finite-dimensional complex representation** of $S_n$, equality holds if and only if the action is trivial, the matrix is diagonal, or at least one diagonal entry is zero. Positive semidefiniteness forces an entire row to vanish in the last case.

## Scope and argument

The [general conjecture](https://arxiv.org/abs/2202.01867) allows the character sum to run over a subgroup of $S_n$. Here both sums run over the full symmetric group. This proves the ordinary case, with all ranks and orders covered, including the empty label set in Lean. The proper-subgroup problem remains outside the result.

A question about distinguishability of photons suggested the interpolation $I+u(A-I)$ for a unit Gram matrix. A term moving $k$ labels acquires the factor $u^k$. Restriction and randomized growth of Young diagrams produce the same multipliers. Tracking exchanges of one label then controls the character sum. On the matrix side, a Gaussian estimate gives a lower bound for the permanent. The argument compares these bounds after diagonal rescaling, without enumerating orders or relying on external certificates.

The [first-row comparison and earlier finite-order results](https://arxiv.org/abs/2609.13412) and the [Gaussian translation argument](https://arxiv.org/abs/2612.07595) inform different parts of the proof. The formal development uses hives where Section 11 of the manuscript uses highest vectors. The verification concerns the two formal claims. The explanatory derivations and physical interpretation remain open to review.

## Check the statements

[Challenge.lean](Challenge.lean) imports only Mathlib and displays both sums explicitly. Its two deliberate `sorry` placeholders specify the targets for Comparator. [Solution.lean](Solution.lean) imports the proof libraries separately and proves both statements without importing Challenge.

| Comparator declaration | Underlying proof |
| --- | --- |
| `OrdinaryLiebRegistry.dominance` | [`OrdinaryLieb.lieb_irreducible`](OrdinaryLieb/Dominance.lean) |
| `OrdinaryLiebRegistry.equality_iff` | [`OrdinaryLieb.lieb_equality_iff`](LiebFurther/AllEquality.lean) |

This branch combines the two Lean libraries of [v0.1.0](https://github.com/Saigyukari/ordinary-lieb-dominance/tree/8dd3cab914ef900a43c5a4c3ccfb039dfaf1216d) in one Lake project. With Git and [Elan](https://github.com/leanprover/elan) installed, run the following from this checkout.

```sh
lake exe cache get
lake build
lake env lean CoreAudit.lean
lake env lean SupplementAudit.lean
printf '%s\n' 'import Solution' '#print axioms OrdinaryLiebRegistry.dominance' '#print axioms OrdinaryLiebRegistry.equality_iff' | lake env lean --stdin
```

Both results depend only on `propext`, `Classical.choice` and `Quot.sound`. The [Palomar workflow](.github/workflows/palomar.yml) separately requests full verification of [comparator.json](comparator.json) at the pushed commit. A preflight run is distinct from registry review and registration.

## Provenance and licence

Junkun Huang directed the project. ChatGPT and OpenAI Codex contributed substantially to the derivations, writing and Lean formalization. [formalization.yaml](formalization.yaml) records the sources, methods and review status. The [Apache-2.0 licence](LICENSE) covers this Lean branch. The linked manuscripts and upstream dependencies retain their own terms.
