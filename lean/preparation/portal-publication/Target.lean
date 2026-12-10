import Mathlib

open scoped BigOperators

def BibakNetworkCoherence.probability (p : Bool → ℝ) : Prop :=
  (∀ b, 0 ≤ p b) ∧ (∑ b, p b) = 1

def BibakNetworkCoherence.parity {n : ℕ} (a : Fin n → Bool) : ℕ :=
  (∑ i, (a i).toNat) % 2

noncomputable def BibakNetworkCoherence.classicalMixture
    (n : ℕ) (γ : ℝ) (p q : Fin n → Bool → ℝ) (a : Fin n → Bool) : ℝ :=
  γ * (∏ i, p i (a i)) + (1 - γ) * (∏ i, q i (a i))

noncomputable def BibakNetworkCoherence.coherenceMerit
    (n : ℕ) (r : (Fin n → Bool) → ℝ) : ℝ :=
  (1 / 2) * |(∑ a ∈ Finset.univ.filter (fun a => BibakNetworkCoherence.parity a = 0),
    ∑ b ∈ Finset.univ.filter (fun b => BibakNetworkCoherence.parity b = 0),
      if a ≠ b then r a * r b else 0) -
    ∑ a ∈ Finset.univ.filter (fun a => BibakNetworkCoherence.parity a = 1),
    ∑ b ∈ Finset.univ.filter (fun b => BibakNetworkCoherence.parity b = 1),
      if a ≠ b then r a * r b else 0|

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    IsGreatest {c : ℝ | ∃ γ ∈ Set.Icc (0 : ℝ) 1, ∃ p q : Fin n → Bool → ℝ,
      (∀ i, BibakNetworkCoherence.probability (p i)) ∧
      (∀ i, BibakNetworkCoherence.probability (q i)) ∧
      c = BibakNetworkCoherence.coherenceMerit n
        (BibakNetworkCoherence.classicalMixture n γ p q)} (1 / 4)
