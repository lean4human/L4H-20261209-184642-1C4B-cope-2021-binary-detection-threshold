import Mathlib

open scoped BigOperators

/-- Two parties with m inputs each and binary outputs, with no signalling. -/
def cope2021IsNSBox {m : ℕ} (p : Fin m → Fin m → Bool → Bool → ℝ) : Prop :=
  (∀ x y a b, 0 ≤ p x y a b) ∧
  (∀ x y, ∑ a, ∑ b, p x y a b = 1) ∧
  (∀ x y y' a, ∑ b, p x y a b = ∑ b, p x y' a b) ∧
  (∀ x x' y b, ∑ a, p x y a b = ∑ a, p x' y a b)

/-- Independent loss at common efficiency η. The output none denotes failure. -/
def cope2021Lossy {m : ℕ} (η : ℝ) (p : Fin m → Fin m → Bool → Bool → ℝ) :
    Fin m → Fin m → Option Bool → Option Bool → ℝ :=
  fun x y a b => match a, b with
  | some a, some b => η ^ 2 * p x y a b
  | some a, none => η * (1 - η) * ∑ b, p x y a b
  | none, some b => η * (1 - η) * ∑ a, p x y a b
  | none, none => (1 - η) ^ 2

/-- Local tables are probability mixtures of pairs of deterministic responses. -/
def cope2021IsLocal {m : ℕ} (q : Fin m → Fin m → Option Bool → Option Bool → ℝ) : Prop :=
  ∃ w : ((Fin m → Option Bool) × (Fin m → Option Bool)) → ℝ,
    (∀ s, 0 ≤ w s) ∧
    (∑ s, w s = 1) ∧
    (∀ x y a b, q x y a b = ∑ s, w s *
      (if s.1 x = a ∧ s.2 y = b then 1 else 0))

/-- The highest efficiency, as a supremum, at which every box is local after loss. -/
noncomputable def cope2021EtaStar (m : ℕ) : ℝ :=
  sSup {η : ℝ | 0 ≤ η ∧ η ≤ 1 ∧
    ∀ p : Fin m → Fin m → Bool → Bool → ℝ, cope2021IsNSBox p → cope2021IsLocal (cope2021Lossy η p)}

/-- Cope's symmetric binary-outcome no-signalling detection threshold conjecture. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 2 ≤ m → cope2021EtaStar m = 4 / (m + 4)
