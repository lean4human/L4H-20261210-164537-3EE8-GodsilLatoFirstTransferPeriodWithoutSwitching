import Mathlib

open Matrix
open scoped Matrix Matrix.Norms.Operator

/-- The real skew adjacency matrix of a finite simple unweighted oriented graph,
represented over the complex numbers. -/
def godsilLatoOrientedAdjacency {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  Aᵀ = -A ∧ (∀ i, A i i = 0) ∧
    ∀ i j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1

/-- A modulus-one transition entry expresses perfect state transfer.
The real orthogonal evolution of an oriented adjacency allows both signs. -/
noncomputable def godsilLatoTransfer {n : ℕ}
    (A : Matrix (Fin n) (Fin n) ℂ) (a b : Fin n) (t : ℝ) : Prop :=
  let U : Matrix (Fin n) (Fin n) ℂ := NormedSpace.exp ((t : ℂ) • A)
  ‖U b a‖ = 1

/-- A signed permutation preserves the adjacency by conjugation and sends
the coordinate line at a to the coordinate line at b. -/
def godsilLatoSwitching {n : ℕ}
    (A : Matrix (Fin n) (Fin n) ℂ) (a b : Fin n) : Prop :=
  ∃ (σ : Equiv.Perm (Fin n)) (s : Fin n → ℂ),
    (∀ i, s i = 1 ∨ s i = -1) ∧ σ a = b ∧
    ∀ i j, A i j = s i * s j * A (σ i) (σ j)

/-- The ratio of the first positive transfer for the specified ordered pair
to the least positive vertex return, with no connecting switching automorphism. -/
noncomputable def godsilLatoRatioRealizable (r : ℝ) : Prop :=
  ∃ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℂ) (a b : Fin n) (T : ℝ),
    godsilLatoOrientedAdjacency A ∧ a ≠ b ∧
    ¬ godsilLatoSwitching A a b ∧
    IsLeast {t : ℝ | 0 < t ∧ godsilLatoTransfer A a a t} T ∧
    IsLeast {t : ℝ | 0 < t ∧ godsilLatoTransfer A a b t} (r * T)

/-- Godsil–Lato, Section 8, second question, with the exact
ratio classification deduced from Song's Theorem 1.1 and Lemma 6.5. -/
def wishpool_target_prop : Prop :=
  ∀ r : ℝ, godsilLatoRatioRealizable r ↔
    0 < r ∧ r < 1 ∧ ∃ q : ℚ, Real.cos (2 * Real.pi * r) = (q : ℝ)
