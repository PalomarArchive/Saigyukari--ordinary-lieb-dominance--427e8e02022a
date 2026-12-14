module

public import Mathlib.RepresentationTheory.Character
public import Mathlib.Analysis.Matrix.Order
public import Mathlib.LinearAlgebra.Matrix.IsDiag

/-!
# Ordinary permanental dominance and equality

The two sums range over every permutation of a finite label set. The left side
is the character immanant divided by the character at the identity. The right
side is the permanent in row order. With ComplexOrder the difference of the
right and left sides must be real and nonnegative.

The inequality allows arbitrary rank and includes the empty label set.
The equality theorem also covers reducible, nonzero finite-dimensional
representations. A trivial representation acts by the identity for every
permutation. We make no assertion for characters of proper subgroups.
-/

public section
open scoped ComplexOrder

namespace OrdinaryLiebRegistry

/-- Lieb's inequality for each ordinary irreducible complex character. -/
theorem dominance {ι V : Type*} [Fintype ι] [DecidableEq ι]
    [AddCommGroup V] [Module ℂ V]
    (ρ : Representation ℂ (Equiv.Perm ι) V) [ρ.IsIrreducible]
    (A : Matrix ι ι ℂ) (hA : A.PosSemidef) :
    (∑ σ : Equiv.Perm ι, ρ.character σ * ∏ i, A i (σ i)) / ρ.character 1 ≤
      ∑ σ : Equiv.Perm ι, ∏ i, A i (σ i) := by
  sorry

/-- Equality holds precisely for a trivial action, a diagonal matrix,
or a matrix with at least one zero diagonal entry. -/
theorem equality_iff {ι V : Type*} [Fintype ι] [DecidableEq ι]
    [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [Nontrivial V]
    (ρ : Representation ℂ (Equiv.Perm ι) V)
    (A : Matrix ι ι ℂ) (hA : A.PosSemidef) :
    (∑ σ : Equiv.Perm ι, ρ.character σ * ∏ i, A i (σ i)) / ρ.character 1 =
      (∑ σ : Equiv.Perm ι, ∏ i, A i (σ i)) ↔
        ρ.IsTrivial ∨ A.IsDiag ∨ ∃ i, A i i = 0 := by
  sorry

end OrdinaryLiebRegistry
