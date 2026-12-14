/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CompactReturn
import ABCFlow.ShiftEntropy

/-!
Construction of the unweakened return-horseshoe target from actual compact
first-return data and finite coded-orbit realization. The finite realization
premise and the return data still require the numerical and planar covering
arguments; this module does not assert an unconditional ABC horseshoe.
-/

set_option autoImplicit false

namespace ABCFlow.CompactReturnData

open Set

/-- Every finite set of two-sided coding and actual-return constraints can
be realized. This is the finite covering/orbit input of the construction. -/
def FiniteRealization (D : CompactReturnData) (label : D.domain → Fin 2) : Prop :=
  ∀ a : TwoShift, ∀ s : Finset ℤ, ∃ x : ℤ → D.domain,
    ∀ n ∈ s, label (x n) = a n ∧ D.returnPoint (x n) = (x (n + 1) : Torus)

noncomputable def code (D : CompactReturnData) (label : D.domain → Fin 2)
    (x : D.invariantSet) : TwoShift :=
  ClosedOrbits.code label (D.orbitHomeomorph.symm x)

theorem code_continuous (D : CompactReturnData) (label : D.domain → Fin 2)
    (hl : Continuous label) : Continuous (D.code label) :=
  (ClosedOrbits.code_continuous hl).comp D.orbitHomeomorph.symm.continuous

theorem code_surjective (D : CompactReturnData) (label : D.domain → Fin 2)
    (hl : Continuous label) (hfinite : D.FiniteRealization label) :
    Function.Surjective (D.code label) := by
  letI : CompactSpace D.domain := isCompact_iff_compactSpace.mp D.compact
  have hs : Function.Surjective (ClosedOrbits.code (R := D.relation) label) := by
    apply ClosedOrbits.code_surjective D.relation_closed hl
    intro a s
    obtain ⟨x, hx⟩ := hfinite a s
    exact ⟨x, fun n hn => hx n hn⟩
  exact hs.comp D.orbitHomeomorph.symm.surjective

theorem code_semiconj (D : CompactReturnData) (label : D.domain → Fin 2) :
    Function.Semiconj (D.code label) D.returnMap shift := by
  intro x
  change ClosedOrbits.code label (D.orbitHomeomorph.symm (D.orbitHomeomorph
    (ClosedOrbits.shift D.relation (D.orbitHomeomorph.symm x)))) = _
  rw [D.orbitHomeomorph.symm_apply_apply]
  rfl

/-- Keep symbol-dependent physical roof bounds for the later flow-entropy
argument, rather than discarding them in favour of a single maximum. -/
theorem returnTime_le_of_label_bound (D : CompactReturnData) (label : D.domain → Fin 2)
    (upper : Fin 2 → ℝ) (hupper : ∀ x : D.domain, D.time x ≤ upper (label x))
    (x : D.invariantSet) : D.returnTime x ≤ upper (D.code label x 0) :=
  hupper ((D.orbitHomeomorph.symm x).val 0)

/-- The result is the original target structure: a compact invariant subset
of N0, a return homeomorphism, continuous positive physical first-return
roof, onto full two-sided coding and the actual return-entropy lower bound. -/
noncomputable def horseshoe (D : CompactReturnData) (label : D.domain → Fin 2)
    (hl : Continuous label) (hfinite : D.FiniteRealization label) : ReturnHorseshoe := by
  letI : CompactSpace D.invariantSet := isCompact_iff_compactSpace.mp D.invariantSet_compact
  have hs := D.code_surjective label hl hfinite
  have hn : D.invariantSet.Nonempty := by
    obtain ⟨x, _⟩ := hs (fun _ => 0)
    exact ⟨x, x.property⟩
  exact {
    invariantSet := D.invariantSet
    nonempty := hn
    compact := D.invariantSet_compact
    subset_N0 := D.invariantSet_subset_N0
    returnMap := D.returnMap
    returnTime := D.returnTime
    continuous_returnTime := D.returnTime_continuous
    firstReturn := D.returnTime_firstReturn
    returnMap_eq_flow := D.returnMap_eq_flow
    code := D.code label
    continuous_code := D.code_continuous label hl
    onto_code := hs
    semiconjugacy := D.code_semiconj label
    return_entropy := entropy_lower_of_fullShift_factor D.returnMap (D.code label)
      (D.code_continuous label hl) hs (D.code_semiconj label)
  }

theorem fullShiftClaim_of_finite_returns (D : CompactReturnData) (label : D.domain → Fin 2)
    (hl : Continuous label) (hfinite : D.FiniteRealization label) : FullShiftClaim :=
  ⟨D.horseshoe label hl hfinite⟩

end ABCFlow.CompactReturnData
