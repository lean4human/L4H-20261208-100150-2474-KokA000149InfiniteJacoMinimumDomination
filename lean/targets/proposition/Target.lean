import Mathlib.Analysis.Complex.ExponentialBounds

/-- Endpoint list through index `n`, with a dummy entry at zero. -/
def kokJacoEndpoints : ℕ → Array ℕ
  | 0 => List.toArray [0]
  | n + 1 =>
      let endpoints := kokJacoEndpoints n
      let i := n + 1
      let indegree := ((Finset.range i).filter fun k => 1 ≤ k ∧ i ≤ endpoints[k]!).card
      endpoints.push (2 * i - indegree)

/-- The greatest index reached by the forward edges from vertex `i`. -/
def kokJacoRight (i : ℕ) : ℕ :=
  (kokJacoEndpoints i).back!

def kokJacoAdjacent (i j : ℕ) : Prop :=
  (i < j ∧ j ≤ kokJacoRight i) ∨ (j < i ∧ i ≤ kokJacoRight j)

def kokJacoA000149 : Set ℕ :=
  {i | ∃ t : ℕ, i = ⌊(Real.exp 1) ^ t⌋₊}

/-- For a set of positive labels, domination uses the closed neighborhoods. -/
def kokJacoDominates (S : Set ℕ) : Prop :=
  ∀ i : ℕ, 1 ≤ i → ∃ j ∈ S, i = j ∨ kokJacoAdjacent i j

/-- Conjecture 2.12, first paragraph. An embedding expresses cardinal comparison. -/
def wishpool_target_prop : Prop :=
  kokJacoDominates kokJacoA000149 ∧
    ∀ S : Set ℕ, (∀ i ∈ S, 1 ≤ i) → kokJacoDominates S →
      Nonempty (kokJacoA000149 ↪ S)
