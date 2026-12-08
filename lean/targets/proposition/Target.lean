import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Logic.Equiv.Fin.Rotate

open scoped BigOperators

/-- The ordered sites satisfy Eq. (6), with `finRotate` advancing one site cyclically. -/
def encisoChainSites {N : ℕ} (ξ : Fin N → ℝ) : Prop :=
  StrictMono ξ ∧
    ∀ i, ξ i = 1 / (ξ i - ξ ((finRotate N).symm i)) +
      1 / (ξ i - ξ (finRotate N i))

/-- Eq. (5) in the basis of spin configurations, acting on real amplitudes. -/
noncomputable def encisoChainAction {N n : ℕ} (ξ : Fin N → ℝ)
    (ψ : (Fin N → Fin n) → ℝ) (s : Fin N → Fin n) : ℝ :=
  ∑ i : Fin N,
    let j := finRotate N i
    (ψ s - ψ (s ∘ Equiv.swap i j)) / (ξ i - ξ j) ^ 2

/-- A real energy admits a nonzero eigenstate of the chain Hamiltonian. -/
def encisoChainEnergy {N : ℕ} (n : ℕ) (ξ : Fin N → ℝ) (E : ℝ) : Prop :=
  ∃ ψ : (Fin N → Fin n) → ℝ, ψ ≠ 0 ∧ ∀ s, encisoChainAction ξ ψ s = E * ψ s

/-- The integer-energy assertion of Conjecture 2 in arXiv:0704.3046v1. -/
def wishpool_target_prop : Prop :=
  ∀ (N n : ℕ), 5 ≤ N → 2 ≤ n →
    ∀ ξ : Fin N → ℝ, encisoChainSites ξ →
      ∀ z : ℤ, encisoChainEnergy n ξ (z : ℝ) ↔
        z = 0 ∨ z = 1 ∨ z = 2 ∨ (3 ≤ n ∧ z = 3)
