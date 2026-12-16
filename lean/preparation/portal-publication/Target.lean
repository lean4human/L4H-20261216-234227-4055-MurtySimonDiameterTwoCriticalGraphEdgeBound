import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
    G.ediam = 2 →
    (∀ e ∈ G.edgeSet, 2 < (G.deleteEdges {e}).ediam) →
    G.edgeFinset.card ≤ n ^ 2 / 4
