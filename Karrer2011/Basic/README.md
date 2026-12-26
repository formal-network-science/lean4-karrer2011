# General mathematics

Lemmas that say nothing about network science, filed by field as Mathlib files them
(`Combinatorics/`, `Probability/`, … in `Karrer2011/Basic/`) and named as Mathlib would name
them, so that they can be contributed to Mathlib. They import only Mathlib.

Before adding one, search Mathlib, lean4-netsci (`NetworkScience/ForMathlib/`) and lean4-netsci-sbm
(`NetSciSbm/ForMathlib/`): a lemma that a second repository of the collection needs moves up the
tree, to the lowest hub above both (lean4-netsci, docs/CONVENTIONS.md, Section 4).

| Module | Contents |
| --- | --- |
| `Analysis/SpecialFunctions/LogTangent` | the logarithm below its tangent lines |
| `Probability/Gamma` | the support of the gamma law, and the integral of `x^e exp(-c x)` against it |
| `Probability/PoissonPi` | finite products of Poisson laws: currying, regrouping and convolution |

The general lemmas that other papers of the collection also use are in lean4-netsci's
`NetworkScience/ForMathlib/`: the Poisson laws, Poisson splitting, sums over the pairs of `Fin n`
and the Dirichlet law. The sums over the pairs in a common fiber of a map are in lean4-netsci-sbm's
`NetSciSbm/ForMathlib/`.
