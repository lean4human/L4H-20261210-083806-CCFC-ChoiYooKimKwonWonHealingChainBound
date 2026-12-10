import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Finset

private noncomputable def ChoiHealing.mono {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (c : V → Bool) : Finset (Sym2 V) := by
  classical
  exact G.edgeFinset.filter
    (Sym2.lift ⟨fun u v => c u = c v, fun _ _ => propext eq_comm⟩)

/-- The minimum number of monochromatic unordered edges of a Boolean colouring. -/
noncomputable def ChoiHealing.frustration {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : ℕ :=
  sInf (Set.range (fun c : V → Bool => (ChoiHealing.mono G c).card))

/-- Vertex deletion uses the actual induced graph on the complement. -/
noncomputable def ChoiHealing.phi {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (X : Finset V) : ℕ :=
  X.card + ChoiHealing.frustration (G.induce {v | v ∉ X})

/-- Tightness includes independence, as in Appendix B. -/
def ChoiHealing.Tight {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (X : Finset V) : Prop :=
  G.IsIndepSet (X : Set V) ∧ ChoiHealing.phi G X = ChoiHealing.frustration G

/-- A tight set is augmentable by a new vertex while preserving tightness. -/
def ChoiHealing.Augmentable {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (X : Finset V) : Prop :=
  ChoiHealing.Tight G X ∧ ∃ v, v ∉ X ∧ ChoiHealing.Tight G (insert v X)

/-- A tight set is stuck when it has no tight independent augmentation. -/
def ChoiHealing.Stuck {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (X : Finset V) : Prop :=
  ChoiHealing.Tight G X ∧ ¬ ChoiHealing.Augmentable G X

/-- A uniform bound on replacements before augmentation is possible. -/
def wishpool_target_prop : Prop :=
  ∃ C : ℕ, ∀ (V : Type) [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj],
    G.Connected → (∀ v, G.degree v ≤ 3) →
    ¬ Nonempty (G ≃g SimpleGraph.completeGraph (Fin 4)) →
    ∀ S : Finset V, ChoiHealing.Stuck G S → 1 ≤ ChoiHealing.frustration (G.induce {v | v ∉ S}) →
    ∃ T : Finset V, ChoiHealing.Augmentable G T ∧ T.card = S.card ∧ (S \ T).card ≤ C
