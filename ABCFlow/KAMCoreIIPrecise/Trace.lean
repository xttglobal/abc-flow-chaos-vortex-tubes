/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIPrecise.Column0.Consumer
import ABCFlow.KAMCoreIIPrecise.Column1.Consumer
import ABCFlow.KAMCoreIIPrecise.Field
import ABCFlow.KAMCoreIISourceCoverage
import ABCFlow.KAMCoreIIEllipticity
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.KAMCoreIIPrecise
open Set KAM
open KAMCoreIIC0
def delta : ℚ := 4/100000000000
def traceBox : RationalInterval := ⟨11206969/10000000,11207011/10000000⟩
def expressionBox : RationalInterval := KAMCoreIIFrameTrace.timeCandidate delta
  Family.state199.remainderFrame coefficientBoxA coefficientBoxB
  Column0.finalCoordinateBox Column1.finalCoordinateBox
theorem scalar_gate : expressionBox.Included traceBox := by decide +kernel

theorem trace_expression_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (T : ℝ)
    (hT : T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000)) :
    coreIITraceExpression (field (Real.pi • chart .ii m))
      (flowDerivative T (Real.pi • chart .ii m) (e₁ .ii))
      (flowDerivative T (Real.pi • chart .ii m) (e₂ .ii)) ∈ traceBox := by
  obtain ⟨v,hv,hvm⟩ := coreIIParam_preimage m hm
  have hstart : coreIIStart v = Real.pi • chart .ii m := by rw [coreIIStart,hvm]
  have hU := Column0.final_mem v hv
  have hV := Column1.final_mem v hv
  rw [hstart] at hU hV
  have hd : |T-(Family.centerTime : ℝ)| ≤ (delta : ℝ) := by
    apply abs_le.mpr
    norm_num only [Family.centerTime,delta,Rat.cast_div,Rat.cast_ofNat]
    constructor <;> linarith [hT.1,hT.2]
  have hn : coreIIEvent (field (Real.pi • chart .ii m)) ≠ 0 := by
    have hp : (0 : ℝ) < (speedBox.lo : ℝ) := by exact_mod_cast (show 0 < speedBox.lo by decide +kernel)
    exact (hp.trans_le (speed_mem m hm).1).ne'
  have h := KAMCoreIIFrameTrace.trace_time_mem (field (Real.pi • chart .ii m))
    (Real.pi • chart .ii m) (e₁ .ii) (e₂ .ii) hn
    (coefficient_mem m hm).1 (coefficient_mem m hm).2 Family.state199.remainderFrame
    hU hV (by decide +kernel : 0 ≤ delta) (by decide +kernel : delta < 1/2) hd
  exact RationalInterval.mem_of_included scalar_gate h

theorem core_ii_return_trace_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (T : ℝ)
    (hT : T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000))
    (τ : Plane → ℝ) (P : Plane → Plane) (haτ : DifferentiableAt ℝ τ m)
    (haP : DifferentiableAt ℝ P m) (hτ : τ m=T) (hP : P m=m)
    (he : ReturnEquation .ii τ P m) :
    Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap) ∈ traceBox := by
  have hn : coreIIEvent (scaledField (chart .ii m)) ≠ 0 :=
    neg_ne_zero.mpr (normal_field_ne_zero_on_fluxBox .ii (recordedFixedBox_subset_fluxBox .ii hm))
  rw [core_ii_return_trace_physical m T τ P haτ haP hτ hP he hn]
  exact trace_expression_mem m hm T hT

theorem core_ii_precise_return_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ (τ : Plane → ℝ) (P : Plane → Plane),
        τ m=T ∧ P m=m ∧ AnalyticAt ℝ τ m ∧ AnalyticAt ℝ P m ∧
        ReturnEquation .ii τ P m ∧ (fderiv ℝ P m).toLinearMap.det=1 ∧
        Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap) ∈ traceBox := by
  obtain ⟨m,hm,T,hT,hp,hc,τ,P,hτ,hP,haτ,haP,he,hd,hl,hu⟩ :=
    KAMCoreIIC1.core_ii_elliptic_return_exists
  exact ⟨m,hm,T,hT,hp,hc,τ,P,hτ,hP,haτ,haP,he,hd,
    core_ii_return_trace_mem m hm T hT τ P haτ.differentiableAt haP.differentiableAt hτ hP he⟩

end ABCFlow.KAMCoreIIPrecise
