module

public import OrdinaryLieb.Dominance
public import LiebFurther.AllEquality

/-! The two proofs use the released development directly. -/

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
  exact OrdinaryLieb.lieb_irreducible ρ hA

/-- Equality holds precisely for a trivial action, a diagonal matrix,
or a matrix with at least one zero diagonal entry. -/
theorem equality_iff {ι V : Type*} [Fintype ι] [DecidableEq ι]
    [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [Nontrivial V]
    (ρ : Representation ℂ (Equiv.Perm ι) V)
    (A : Matrix ι ι ℂ) (hA : A.PosSemidef) :
    (∑ σ : Equiv.Perm ι, ρ.character σ * ∏ i, A i (σ i)) / ρ.character 1 =
      (∑ σ : Equiv.Perm ι, ∏ i, A i (σ i)) ↔
        ρ.IsTrivial ∨ A.IsDiag ∨ ∃ i, A i i = 0 := by
  exact OrdinaryLieb.lieb_equality_iff ρ hA

end OrdinaryLiebRegistry
