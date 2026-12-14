/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIPrecise.Trace
import ABCFlow.KAMSelectedNumeratorContext

/-! The retained-data raw linear binding for core ii. On the recorded fixed box,
the projected first variations along the two chart directions lie in `boxes`,
which are included in the linear entries `SelectedNumerator.P.A` of the
selected numerator packet. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.SelectedLinear
open KAMCoreIIFrameTrace

theorem oneRow_time_mem (a x u : Space) {A C : JetChecker.Box}
    (ha : ∀ i, a i ∈ A i) (B : Fin 3 → RationalVector)
    {s t : ℝ} (hu : FrameMem B C (flowDerivative s x u)) {δ : ℚ}
    (hδ : 0 ≤ δ) (hsmall : δ < 1/2) (ht : |t-s| ≤ (δ : ℝ)) :
    dot a (flowDerivative t x u) ∈
      (projection A B C).pad
        (coefficientMagnitude A * variationalTimePad δ (frameBox B C)) := by
  apply RationalInterval.pad_mem (projection_mem a ha B hu)
  exact dot_error_le a ha (flowDerivative t x u) (flowDerivative s x u)
    (time_error_le x u hδ hsmall ht hu.world_mem)

def columns : Fin 2 → JetChecker.Box :=
  ![KAMCoreIIPrecise.Column0.finalCoordinateBox,
    KAMCoreIIPrecise.Column1.finalCoordinateBox]

def rows : Fin 2 → JetChecker.Box :=
  ![KAMCoreIIPrecise.coefficientBoxA,KAMCoreIIPrecise.coefficientBoxB]

def boxes (j i : Fin 2) : RationalInterval :=
  (projection (rows i) KAMCoreIIC0.Family.state199.remainderFrame (columns j)).pad
    (coefficientMagnitude (rows i) * variationalTimePad KAMCoreIIPrecise.delta
      (frameBox KAMCoreIIC0.Family.state199.remainderFrame (columns j)))

theorem projected_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (T : ℝ)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
      (1238586462637/100000000000)) (j i : Fin 2) :
    dot (![coefficientA (field (Real.pi • chart .ii m)),
      coefficientB (field (Real.pi • chart .ii m))] i)
      (flowDerivative T (Real.pi • chart .ii m) (![e₁ .ii,e₂ .ii] j)) ∈ boxes j i := by
  obtain ⟨v,hv,hvm⟩ := coreIIParam_preimage m hm
  have hstart : coreIIStart v = Real.pi • chart .ii m := by rw [coreIIStart,hvm]
  have hU := KAMCoreIIPrecise.Column0.final_mem v hv
  have hV := KAMCoreIIPrecise.Column1.final_mem v hv
  rw [hstart] at hU hV
  have hd : |T-(KAMCoreIIC0.Family.centerTime : ℝ)| ≤ (KAMCoreIIPrecise.delta : ℝ) := by
    apply abs_le.mpr
    norm_num only [KAMCoreIIC0.Family.centerTime,KAMCoreIIPrecise.delta,
      Rat.cast_div,Rat.cast_ofNat]
    constructor <;> linarith [hT.1,hT.2]
  obtain ⟨ha,hb⟩ := KAMCoreIIPrecise.coefficient_mem m hm
  have hδ : 0 ≤ KAMCoreIIPrecise.delta := by decide +kernel
  have hsmall : KAMCoreIIPrecise.delta < 1/2 := by decide +kernel
  fin_cases j <;> fin_cases i
  · exact oneRow_time_mem _ _ _ ha _ hU hδ hsmall hd
  · exact oneRow_time_mem _ _ _ hb _ hU hδ hsmall hd
  · exact oneRow_time_mem _ _ _ ha _ hV hδ hsmall hd
  · exact oneRow_time_mem _ _ _ hb _ hV hδ hsmall hd

theorem included00 : (boxes 0 0).Included (SelectedNumerator.P.A 0 0) := by decide +kernel
theorem included01 : (boxes 0 1).Included (SelectedNumerator.P.A 0 1) := by decide +kernel
theorem included10 : (boxes 1 0).Included (SelectedNumerator.P.A 1 0) := by decide +kernel
theorem included11 : (boxes 1 1).Included (SelectedNumerator.P.A 1 1) := by decide +kernel

theorem included (j i : Fin 2) : (boxes j i).Included (SelectedNumerator.P.A j i) := by
  fin_cases j <;> fin_cases i
  · exact included00
  · exact included01
  · exact included10
  · exact included11

end ABCFlow.KAM.SelectedLinear
