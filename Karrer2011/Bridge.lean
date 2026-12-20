module

public import Karrer2011.StandardSBM
public import NetworkScience.Multigraph.Blocks
public import NetworkScience.Partition.Basic

/-! # The paper's networks as the multigraphs of `NetworkScience`

The adjacency matrices of the paper, symmetric with even diagonal (`IsAdj`), are those of the
multigraphs of `NetworkScience.Multigraph`, and the paper's degrees, number of edges, group sizes,
block counts `m_rs` and total degrees `κ_r` are the multigraph's degrees, number of edges, block
sizes, block counts and block degrees. -/

@[expose] public section

open Finset NetworkScience

namespace Karrer2011

variable {n K : ℕ}

/-- The multigraph of an adjacency matrix has that adjacency matrix. -/
theorem adj_ofAdj {A : Fin n → Fin n → ℕ} (hA : IsAdj A) : (Multigraph.ofAdj A).adj = A :=
  Multigraph.adj_ofAdj hA.1 hA.2

/-- The adjacency matrix of a multigraph is symmetric with even diagonal. -/
theorem isAdj_adj (G : Multigraph (Fin n)) : IsAdj G.adj :=
  ⟨G.adj_comm, G.even_adj_self⟩

/-- The degree `k_i` is the multigraph's degree. -/
theorem degree_eq_degree_ofAdj {A : Fin n → Fin n → ℕ} (hA : IsAdj A) (i : Fin n) :
    degree A i = (Multigraph.ofAdj A).degree i := by
  rw [Multigraph.degree, adj_ofAdj hA, degree]

/-- The number of edges `m` is the multigraph's. -/
theorem numEdges_eq_numEdges_ofAdj {A : Fin n → Fin n → ℕ} (hA : IsAdj A) :
    numEdges A = (Multigraph.ofAdj A).numEdges := by
  have h1 := (Multigraph.ofAdj A).sum_adj_prod
  rw [adj_ofAdj hA, Fintype.sum_prod_type] at h1
  have h3 : 2 * numEdges A = 2 * (Multigraph.ofAdj A).numEdges := (ssbm_sum_adj hA).symm.trans h1
  omega

/-- The group size `n_r` is the block size of the partition `g`. -/
theorem groupSize_eq_blockSize (g : Fin n → Fin K) (r : Fin K) :
    groupSize g r = blockSize g r :=
  rfl

/-- The block count `m_rs` is the multigraph's block count. -/
theorem blockEdges_eq_blockEdges_ofAdj {A : Fin n → Fin n → ℕ} (hA : IsAdj A) (g : Fin n → Fin K)
    (r s : Fin K) : blockEdges A g r s = (Multigraph.ofAdj A).blockEdges g r s := by
  rw [Multigraph.blockEdges_eq_sum_ite, adj_ofAdj hA, blockEdges]

/-- The total degree `κ_r` is the multigraph's block degree. -/
theorem groupDegree_eq_blockDegree_ofAdj {A : Fin n → Fin n → ℕ} (hA : IsAdj A)
    (g : Fin n → Fin K) (r : Fin K) :
    groupDegree A g r = (Multigraph.ofAdj A).blockDegree g r := by
  rw [Multigraph.blockDegree_eq_sum_degree, groupDegree]
  exact sum_congr rfl fun i _ => degree_eq_degree_ofAdj hA i

end Karrer2011
