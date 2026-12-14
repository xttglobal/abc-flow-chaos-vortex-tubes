/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Prefix

/-! The two-sided stationary path measure as a measurable gluing of trajectories.

The central-state mixture is the two-sided stationary Markov construction;
see Parry, *Intrinsic Markov chains* (1964), Theorem 1. -/
noncomputable section
set_option linter.unusedSectionVars false
open scoped BigOperators
open MeasureTheory ProbabilityTheory Finset Preorder
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- Glue the forward coordinates and the strictly positive backward coordinates. -/
def glue (x : (ℕ → I) × (ℕ → I)) : ℤ → I
  | .ofNat k => x.1 k
  | .negSucc k => x.2 (k+1)

@[simp] theorem glue_nat (x : (ℕ → I) × (ℕ → I)) (k : ℕ) : glue x k = x.1 k := rfl
@[simp] theorem glue_negSucc (x : (ℕ → I) × (ℕ → I)) (k : ℕ) :
    glue x (.negSucc k) = x.2 (k+1) := rfl

@[fun_prop] theorem measurable_glue : Measurable (glue (I := I)) := by
  apply measurable_pi_lambda
  intro k
  cases k <;> fun_prop [glue]

namespace Data
variable (D : Data I)

/-- Two trajectories share the prescribed initial vertex, then are glued on `ℤ`. -/
def centerLaw (i : I) : Measure (ℤ → I) :=
  Measure.map glue ((forward D.P D.hP D.hrow i).prod
    (forward D.reversed.P D.reversed.hP D.reversed.hrow i))

instance centerLaw_isProbability (i : I) : IsProbabilityMeasure (D.centerLaw i) := by
  unfold centerLaw
  exact Measure.isProbabilityMeasure_map measurable_glue.aemeasurable

@[simp] theorem centerLaw_univ (i : I) : D.centerLaw i Set.univ = 1 := measure_univ

/-- The actual measure on the product measurable space of integer-indexed paths. -/
def pathLaw : Measure (ℤ → I) := ∑ i, ENNReal.ofReal (D.pi i) • D.centerLaw i

@[simp] theorem pathLaw_univ : D.pathLaw Set.univ = 1 := by
  simp only [pathLaw, Measure.finsetSum_apply, Measure.smul_apply, smul_eq_mul,
    centerLaw_univ, mul_one]
  rw [← ENNReal.ofReal_sum_of_nonneg (fun i _ => (D.hpi i).le), D.hmass]
  simp

instance pathLaw_isProbability : IsProbabilityMeasure D.pathLaw := ⟨D.pathLaw_univ⟩

end Data

/-- Consecutive cylinders, with any integer starting coordinate. -/
def cyl (a : ℤ) (n : ℕ) (w : Fin (n+1) → I) : Set (ℤ → I) :=
  {x | ∀ k, x (a + (k.val : ℤ)) = w k}

theorem measurableSet_cyl (a : ℤ) (n : ℕ) (w : Fin (n+1) → I) :
    MeasurableSet (cyl a n w) :=
by
  simp only [cyl, Set.setOf_forall]
  exact MeasurableSet.iInter (fun k => measurableSet_eq_fun (measurable_pi_apply _) measurable_const)

/-- Integer translation by one coordinate. -/
def shift (x : ℤ → I) (k : ℤ) : I := x (k+1)
/-- Integer translation in the opposite direction. -/
def unshift (x : ℤ → I) (k : ℤ) : I := x (k-1)

@[fun_prop] theorem measurable_shift : Measurable (shift (I := I)) := by fun_prop [shift]
@[fun_prop] theorem measurable_unshift : Measurable (unshift (I := I)) := by fun_prop [unshift]
@[simp] theorem unshift_shift (x : ℤ → I) : unshift (shift x) = x := by ext k; simp [shift, unshift]
@[simp] theorem shift_unshift (x : ℤ → I) : shift (unshift x) = x := by ext k; simp [shift, unshift]

theorem shift_preimage_cyl (a : ℤ) (n : ℕ) (w : Fin (n+1) → I) :
    shift ⁻¹' cyl a n w = cyl (a+1) n w := by
  ext x
  simp only [cyl, Set.mem_preimage, Set.mem_setOf_eq, shift]
  congr 2
  ring

end Foundations.Entropy.Markov
