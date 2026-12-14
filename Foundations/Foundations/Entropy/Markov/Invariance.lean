/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Cylinders

/-! Uniqueness and translation invariance on the product sigma algebra.

The finite-cylinder uniqueness argument is the pi-system uniqueness theorem.
The empty finite coordinate set is included. -/
noncomputable section
open scoped BigOperators
open MeasureTheory ProbabilityTheory Finset
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- Every finite coordinate restriction factors through a centered consecutive block. -/
theorem finite_restriction_factor (J : Finset ℤ) :
    ∃ m r : ℕ, ∃ g : (Fin (m+r+1) → I) → (J → I),
      g ∘ blockEval (-(m : ℤ)) (m+r) = J.restrict (π := fun _ => I) := by
  obtain ⟨L, hL⟩ := J.finite_toSet.bddBelow
  obtain ⟨U, hU⟩ := J.finite_toSet.bddAbove
  obtain ⟨m, hm⟩ := exists_nat_ge (-L)
  obtain ⟨r, hr⟩ := exists_nat_ge U
  have hb (k : J) : 0 ≤ k.val+(m : ℤ) ∧ k.val ≤ (r : ℤ) := by
    have hl := hL k.property
    have hu := hU k.property
    omega
  let g : (Fin (m+r+1) → I) → (J → I) := fun w k =>
    w ⟨(k.val+(m : ℤ)).toNat, by have := hb k; omega⟩
  refine ⟨m, r, g, ?_⟩
  ext x k
  change x (-(m : ℤ) + ((k.val+(m : ℤ)).toNat : ℤ)) = x k.val
  rw [Int.toNat_of_nonneg (hb k).1]
  congr 1
  ring

/-- Consecutive cylinder values and total mass determine a finite path measure. -/
theorem measure_ext_cyl {μ ν : Measure (ℤ → I)} [IsFiniteMeasure μ]
    (h : ∀ a n (w : Fin (n+1) → I), μ (cyl a n w) = ν (cyl a n w))
    (huniv : μ Set.univ = ν Set.univ) : μ = ν := by
  have hmap (a : ℤ) (n : ℕ) : μ.map (blockEval a n) = ν.map (blockEval a n) := by
    apply Measure.ext_of_singleton
    intro w
    simp only [Measure.map_apply (measurable_blockEval _ _) (measurableSet_singleton _),
      blockEval_preimage_singleton, h]
  apply ext_of_generate_finite (measurableCylinders (fun _ : ℤ => I))
    generateFrom_measurableCylinders.symm isPiSystem_measurableCylinders _ huniv
  intro s hs
  obtain ⟨J, S, hS, rfl⟩ := (mem_measurableCylinders s).mp hs
  obtain ⟨m, r, g, hg⟩ := finite_restriction_factor (I := I) J
  have he : μ.map (J.restrict (π := fun _ => I)) = ν.map (J.restrict (π := fun _ => I)) := by
    rw [← hg, ← Measure.map_map (measurable_of_finite _) (measurable_blockEval _ _),
      ← Measure.map_map (measurable_of_finite _) (measurable_blockEval _ _), hmap]
  have hv := congrArg (fun η : Measure (J → I) => η S) he
  simpa only [cylinder, Measure.map_apply (Finset.measurable_restrict (X := fun _ : ℤ => I) J) hS] using hv

namespace Data
variable (D : Data I)

/-- Uniqueness of the actual unit-mass stationary path law from its raw cylinder formula. -/
theorem pathLaw_unique (ν : Measure (ℤ → I)) (hν : ν Set.univ = 1)
    (hc : ∀ a n (w : Fin (n+1) → I), ν (cyl a n w) = ENNReal.ofReal (blockWeight D n w)) :
    ν = D.pathLaw := by
  apply Eq.symm
  apply measure_ext_cyl
  · intro a n w
    rw [D.pathLaw_cyl, hc]
  · rw [D.pathLaw_univ, hν]

/-- The actual two-sided path law is preserved by the shift. -/
theorem map_shift_pathLaw : D.pathLaw.map shift = D.pathLaw := by
  apply D.pathLaw_unique
  · rw [Measure.map_apply measurable_shift MeasurableSet.univ]
    simp
  · intro a n w
    rw [Measure.map_apply measurable_shift (measurableSet_cyl _ _ _),
      shift_preimage_cyl, D.pathLaw_cyl]

theorem shift_measurePreserving : MeasurePreserving shift D.pathLaw D.pathLaw :=
  ⟨measurable_shift, D.map_shift_pathLaw⟩

/-- All integer translations preserve the same path measure. -/
theorem translate_measurePreserving (t : ℤ) :
    MeasurePreserving (fun x : ℤ → I => fun k => x (k+t)) D.pathLaw D.pathLaw := by
  refine ⟨by fun_prop, D.pathLaw_unique _ ?_ ?_⟩
  · rw [Measure.map_apply (by fun_prop) MeasurableSet.univ]
    simp
  · intro a n w
    rw [Measure.map_apply (by fun_prop) (measurableSet_cyl _ _ _)]
    have he : (fun x : ℤ → I => fun k => x (k+t)) ⁻¹' cyl a n w = cyl (a+t) n w := by
      ext x
      simp only [Set.mem_preimage, cyl, Set.mem_setOf_eq]
      simp only [add_right_comm a _ t]
    rw [he, D.pathLaw_cyl]

end Data

section Topology
variable [TopologicalSpace I] [DiscreteTopology I]

/-- The product measurable structure is the Borel structure of the integer path space. -/
theorem path_borel : (inferInstance : MeasurableSpace (ℤ → I)) = borel (ℤ → I) :=
  BorelSpace.measurable_eq

/-- Every finite consecutive cylinder is clopen. -/
theorem isClopen_cyl (a : ℤ) (n : ℕ) (w : Fin (n+1) → I) : IsClopen (cyl a n w) := by
  simp only [cyl, Set.setOf_forall]
  exact isClopen_iInter_of_finite (fun k => (isClopen_discrete ({w k} : Set I)).preimage
    (continuous_apply _))

/-- Shift and inverse shift form a homeomorphism of the actual product path space. -/
def shiftHomeomorph : (ℤ → I) ≃ₜ (ℤ → I) where
  toFun := shift
  invFun := unshift
  left_inv := unshift_shift
  right_inv := shift_unshift
  continuous_toFun := by fun_prop [shift]
  continuous_invFun := by fun_prop [unshift]

end Topology
end Foundations.Entropy.Markov
