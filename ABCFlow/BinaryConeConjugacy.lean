/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CertifiedConeBridge
import Mathlib.Topology.Instances.CantorSet
import Mathlib.Logic.Equiv.Nat

/-! Injectivity of the original full two-symbol N0 coding under the actual
cone-enclosure premise. A long branch accumulates eight positive cone
increments. No symbolic-period lifting or coding injectivity is assumed.
-/
set_option autoImplicit false
namespace ABCFlow
open ConeUniqueness

namespace CompactReturnData

theorem sourceCoordinate_injective (D : CompactReturnData) :
    Function.Injective D.sourceCoordinate := by
  intro x y h
  apply Subtype.ext
  rw [← D.sourceCoordinate_projects x, ← D.sourceCoordinate_projects y, h]

theorem targetCoordinate_next (D : CompactReturnData) (o : D.Orbit) (n : ℤ) :
    D.targetCoordinate (o.val n) = D.sourceCoordinate (o.val (n + 1)) := by
  apply Subtype.ext
  apply (D.targetCoordinate_eq_iff _ (D.sourceCoordinate (o.val (n + 1))).property).mpr
  exact (o.property n).trans (D.sourceCoordinate_projects (o.val (n + 1))).symm

def BranchCone (D : CompactReturnData) (label : D.domain → Fin 2) (ε : ℝ) : Prop :=
  ∀ x y : D.domain, label x = label y →
    ε * energy ((D.sourceCoordinate x : ABCFlow.Plane) - D.sourceCoordinate y) ≤
      quadratic ((D.targetCoordinate x : ABCFlow.Plane) - D.targetCoordinate y) -
        quadratic ((D.sourceCoordinate x : ABCFlow.Plane) - D.sourceCoordinate y)

theorem orbitCode_injective_of_branchCone (D : CompactReturnData)
    (label : D.domain → Fin 2) {ε : ℝ} (hε : 0 < ε) (hc : D.BranchCone label ε) :
    Function.Injective (ClosedOrbits.code (R := D.relation) label) := by
  intro o p h
  let x : ℤ → ABCFlow.Plane := fun n => D.sourceCoordinate (o.val n)
  let y : ℤ → ABCFlow.Plane := fun n => D.sourceCoordinate (p.val n)
  have hb (q : D.Orbit) (n : ℤ) (i : Fin 2) : |(D.sourceCoordinate (q.val n)).val i| ≤ 1 :=
    abs_le.mpr ⟨(D.sourceCoordinate (q.val n)).property.1 i,
      (D.sourceCoordinate (q.val n)).property.2 i⟩
  have hs (n : ℤ) : ε * energy (x n - y n) ≤
      quadratic (x (n + 1) - y (n + 1)) - quadratic (x n - y n) := by
    have hh := hc (o.val n) (p.val n) (congrFun h n)
    rw [D.targetCoordinate_next o n, D.targetCoordinate_next p n] at hh
    exact hh
  have he := square_itinerary_unique x y ε hε (hb o) (hb p) hs
  apply Subtype.ext
  funext n
  exact D.sourceCoordinate_injective (Subtype.ext (congrFun he n))

theorem code_injective_of_branchCone (D : CompactReturnData)
    (label : D.domain → Fin 2) {ε : ℝ} (hε : 0 < ε) (hc : D.BranchCone label ε) :
    Function.Injective (D.code label) :=
  (D.orbitCode_injective_of_branchCone label hε hc).comp D.orbitHomeomorph.symm.injective

end CompactReturnData

namespace SectionLegData

theorem short_sourceCoordinate (L : SectionLegData) (p : L.Short) :
    L.returnData.sourceCoordinate (L.parameters.sourceHomeomorph (Sum.inl p)) = p.val.1 := by
  apply Subtype.ext
  exact (L.returnData.sourceCoordinate_eq_iff _ p.val.1.property).mpr rfl

theorem short_targetCoordinate (L : SectionLegData) (p : L.Short) :
    L.returnData.targetCoordinate (L.parameters.sourceHomeomorph (Sum.inl p)) = p.val.2 := by
  apply Subtype.ext
  apply (L.returnData.targetCoordinate_eq_iff _ p.val.2.property).mpr
  exact (L.parameters.data_returnPoint (Sum.inl p)).trans (L.short_flow_eq p)

theorem long_sourceCoordinate (L : SectionLegData) (p : L.Long) :
    L.returnData.sourceCoordinate (L.parameters.sourceHomeomorph (Sum.inr p)) = longCoordinate p 0 := by
  apply Subtype.ext
  exact (L.returnData.sourceCoordinate_eq_iff _ (longCoordinate p 0).property).mpr rfl

theorem long_targetCoordinate (L : SectionLegData) (p : L.Long) :
    L.returnData.targetCoordinate (L.parameters.sourceHomeomorph (Sum.inr p)) = longCoordinate p 8 := by
  apply Subtype.ext
  apply (L.returnData.targetCoordinate_eq_iff _ (longCoordinate p 8).property).mpr
  exact (L.parameters.data_returnPoint (Sum.inr p)).trans (L.long_return p).2.1

theorem long_secant_cone (L : SectionLegData) {ε : ℝ} (hε : 0 < ε)
    (hc : ChartSymbolicSystem.SecantCone L ε) (p q : L.Long) :
    ε * energy ((longCoordinate p 0 : ABCFlow.Plane) - longCoordinate q 0) ≤
      quadratic ((longCoordinate p 8 : ABCFlow.Plane) - longCoordinate q 8) -
        quadratic ((longCoordinate p 0 : ABCFlow.Plane) - longCoordinate q 0) := by
  let Q := fun i : ℕ => quadratic ((longCoordinate p i : ABCFlow.Plane) - longCoordinate q i)
  have hstep (i : ℕ) (hi : i < 8) :
      ε * energy ((longCoordinate p i : ABCFlow.Plane) - longCoordinate q i) ≤ Q (i + 1) - Q i := by
    have hh := hc ⟨i + 1, by omega⟩ (longCoordinate q i) (longCoordinate p i)
    rw [long_link p i hi, long_link q i hi] at hh
    exact hh
  have hm (i : ℕ) (hi : i < 8) : Q i ≤ Q (i + 1) := by
    have hn : 0 ≤ ε * energy ((longCoordinate p i : ABCFlow.Plane) - longCoordinate q i) := by
      apply mul_nonneg hε.le
      exact add_nonneg (sq_nonneg _) (sq_nonneg _)
    linarith [hstep i hi]
  have hh : ∀ k : ℕ, k ≤ 7 → Q 1 ≤ Q (k + 1) := by
    intro k
    induction k with
    | zero => intro _; exact le_rfl
    | succ k ih =>
      intro hk
      exact (ih (by omega)).trans (hm (k + 1) (by omega))
  have h0 := hstep 0 (by norm_num)
  have h8 := hh 7 (by norm_num)
  change _ ≤ Q 8 - Q 0
  linarith

theorem branch_cone (L : SectionLegData) {ε : ℝ} (hε : 0 < ε)
    (hc : ChartSymbolicSystem.SecantCone L ε) :
    L.returnData.BranchCone L.branchLabel ε := by
  intro x y hl
  obtain ⟨p, rfl⟩ := L.parameters.sourceHomeomorph.surjective x
  obtain ⟨q, rfl⟩ := L.parameters.sourceHomeomorph.surjective y
  change L.parameters.label ReturnParameters.branchLabel _ =
    L.parameters.label ReturnParameters.branchLabel _ at hl
  rw [L.parameters.data_label, L.parameters.data_label] at hl
  cases p with
  | inl p =>
    cases q with
    | inl q =>
      rw [L.short_sourceCoordinate, L.short_sourceCoordinate,
        L.short_targetCoordinate, L.short_targetCoordinate]
      have hh := hc 0 q.val.1 p.val.1
      rw [p.property, q.property] at hh
      exact hh
    | inr q => simp [ReturnParameters.branchLabel] at hl
  | inr p =>
    cases q with
    | inl q => simp [ReturnParameters.branchLabel] at hl
    | inr q =>
      rw [L.long_sourceCoordinate, L.long_sourceCoordinate,
        L.long_targetCoordinate, L.long_targetCoordinate]
      exact L.long_secant_cone hε hc p q

end SectionLegData

theorem certifiedBinaryCode_injective (h : CertifiedConeDerivativeBounds) :
    Function.Injective certifiedReturnSystem.code := by
  exact certifiedLegData.returnData.code_injective_of_branchCone certifiedLegData.branchLabel
    (by norm_num : (0 : ℝ) < 3 / 10)
    (certifiedLegData.branch_cone (by norm_num : (0 : ℝ) < 3 / 10) (certified_secant_cone h))

noncomputable def certifiedBinaryConjugacy (h : CertifiedConeDerivativeBounds) :
    certifiedReturnSystem.invariantSet ≃ₜ TwoShift := by
  letI : CompactSpace certifiedReturnSystem.invariantSet :=
    isCompact_iff_compactSpace.mp certifiedReturnSystem.compact
  exact Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective certifiedReturnSystem.code
      ⟨certifiedBinaryCode_injective h, certifiedReturnSystem.onto_code⟩)
    certifiedReturnSystem.continuous_code

theorem certifiedBinaryConjugacy_semiconj (h : CertifiedConeDerivativeBounds) :
    Function.Semiconj (certifiedBinaryConjugacy h) certifiedReturnSystem.returnMap shift :=
  certifiedReturnSystem.semiconjugacy

private def finTwoBool : Fin 2 ≃ₜ Bool where
  toFun i := if i = 0 then false else true
  invFun b := if b then 1 else 0
  left_inv i := by fin_cases i <;> rfl
  right_inv b := by cases b <;> rfl
  continuous_toFun := continuous_of_discreteTopology
  continuous_invFun := continuous_of_discreteTopology

/-- The exact N0 invariant set is homeomorphic to the middle-thirds Cantor
set, once the same actual derivative-enclosure premise is discharged. -/
noncomputable def certifiedCantorHomeomorph (h : CertifiedConeDerivativeBounds) :
    certifiedReturnSystem.invariantSet ≃ₜ cantorSet :=
  (certifiedBinaryConjugacy h).trans
    ((Homeomorph.piCongrRight fun _ : ℤ => finTwoBool).trans
      ((Homeomorph.piCongrLeft (Y := fun _ : ℕ => Bool) Equiv.intEquivNat).trans
        cantorSetHomeomorphNatToBool.symm))

end ABCFlow
