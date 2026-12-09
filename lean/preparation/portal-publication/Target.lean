import Mathlib.Combinatorics.Enumerative.DoubleCounting
import Mathlib.Combinatorics.SimpleGraph.CycleGraph
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Finset

/-- The direct product of graphs has an edge exactly when both factors have an edge. -/
def BresarCyclePathBootstrap.dirProd {α β : Type} (G : SimpleGraph α)
    (H : SimpleGraph β) : SimpleGraph (α × β) where
  Adj x y := G.Adj x.1 y.1 ∧ H.Adj x.2 y.2
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.symm⟩⟩
  loopless := ⟨fun _ h => G.irrefl h.1⟩

instance BresarCyclePathBootstrap.instDecidableDirProd {α β : Type}
    (G : SimpleGraph α) (H : SimpleGraph β) [DecidableRel G.Adj]
    [DecidableRel H.Adj] :
    DecidableRel (BresarCyclePathBootstrap.dirProd G H).Adj :=
  fun x y => inferInstanceAs (Decidable (G.Adj x.1 y.1 ∧ H.Adj x.2 y.2))

instance BresarCyclePathBootstrap.instDecidablePath (m : ℕ) :
    DecidableRel (SimpleGraph.pathGraph m).Adj :=
  fun _ _ => decidable_of_iff _ SimpleGraph.pathGraph_adj.symm

/-- One simultaneous round of r-neighbor bootstrap percolation. -/
def BresarCyclePathBootstrap.step {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (r : ℕ) (A : Finset V) :
    Finset V :=
  A ∪ univ.filter fun v => r ≤ (G.neighborFinset v ∩ A).card

/-- The set A percolates if some finite number of rounds infects every vertex. -/
def BresarCyclePathBootstrap.Percolates {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (r : ℕ) (A : Finset V) : Prop :=
  ∃ t : ℕ, (BresarCyclePathBootstrap.step G r)^[t] A = univ

/-- The least cardinality of a nonempty percolating set. -/
noncomputable def BresarCyclePathBootstrap.percolationNumber {V : Type}
    [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (r : ℕ) : ℕ :=
  sInf {k | ∃ A : Finset V, A.Nonempty ∧ A.card = k ∧
    BresarCyclePathBootstrap.Percolates G r A}

/-- The exact 2-neighbor bootstrap percolation number of the cycle-path direct product. -/
def wishpool_target_prop : Prop :=
  ∀ n m : ℕ, 3 ≤ n → 1 ≤ m →
    BresarCyclePathBootstrap.percolationNumber
      (BresarCyclePathBootstrap.dirProd (SimpleGraph.cycleGraph n) (SimpleGraph.pathGraph m)) 2 = n
