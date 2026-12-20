# General mathematics

Lemmas that say nothing about network science, filed by field as Mathlib files them
(`Combinatorics/`, `Probability/`, … in `Karrer2011/Basic/`) and named as Mathlib would name
them, so that they can be contributed to Mathlib. They import only Mathlib.

Before adding one, search Mathlib and lean4-netsci (`NetworkScience/ForMathlib/`): a lemma that a
second repository of the collection needs moves up the tree, to the lowest hub above both
(lean4-netsci, docs/CONVENTIONS.md, Section 4).

| Module | Contents |
| --- | --- |
| `Algebra/BigOperators/FinPairs` | sums and products over the pairs of `Fin n`, split into `i < j`, `j < i` and the diagonal, or over `i ≤ j` |
| `Analysis/SpecialFunctions/LogTangent` | the logarithm below its tangent lines |
| `MeasureTheory/Integral/Dirichlet` | the Dirichlet integral over the scaled simplex, and the Dirichlet law with its moments |
| `Probability/Gamma` | the support of the gamma law, and the integral of `x^e exp(-c x)` against it |
| `Probability/Poisson` | the mean of the Poisson law, and sums of independent Poisson variables |
| `Probability/PoissonPi` | finite products of Poisson laws: currying, regrouping and convolution |
| `Probability/PoissonSplitting` | a Poisson number of independent draws has independent Poisson counts |

`MeasureTheory/Integral/Dirichlet` is a copy of the module of
[lean4-sbm](https://github.com/formal-network-science/lean4-sbm) that formalizes the Dirichlet
integral for Peixoto 2014, on hierarchical block structures.
