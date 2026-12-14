/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SpernerKuhn
import ABCFlow.KAMCoreIPhysicalOrbit
import ABCFlow.FunctionalShooting

/-! A concrete four-face existence consumer for the recorded core-ii box.
It has explicit common-event and whole-face premises; none is supplied by
a floating-point computation. No core-ii existence is asserted here. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
open Set PlanarLoop

def intervalParam (I : RationalInterval) (t : ℝ) : ℝ :=
  ((I.lo : ℝ)+I.hi)/2 + ((I.hi : ℝ)-I.lo)/2*t

theorem intervalParam_mem (I : RationalInterval) (hI : I.lo ≤ I.hi)
    {t : ℝ} (ht : t ∈ Icc (-1 : ℝ) 1) : intervalParam I t ∈ I := by
  have hi : (I.lo : ℝ) ≤ I.hi := Rat.cast_le.mpr hI
  change (I.lo : ℝ) ≤ intervalParam I t ∧ intervalParam I t ≤ (I.hi : ℝ)
  dsimp [intervalParam]
  constructor <;> nlinarith [ht.1,ht.2]

def coreIIParam (v : Plane) : Plane :=
  ![intervalParam (recordedFixedA .ii) (v 0), intervalParam (recordedFixedB .ii) (v 1)]

theorem coreIIParam_mem {v : Plane} (hv : v ∈ cube (Fin 2)) : coreIIParam v ∈ recordedFixedBox .ii := by
  exact ⟨intervalParam_mem _ (by decide +kernel) (mem_cube.mp hv 0),
    intervalParam_mem _ (by decide +kernel) (mem_cube.mp hv 1)⟩

def coreIIStart (v : Plane) : Space := Real.pi • chart .ii (coreIIParam v)
def coreIIEvent : Space →L[ℝ] ℝ := -(normal .ii)

def coreIIResidual (τ : Plane → ℝ) (v : Plane) : Plane :=
  let q := coverFlow (τ v) (coreIIStart v)
  ![-q 1-Real.pi*(coreIIParam v 0)-2*Real.pi,
    q 2-Real.pi*(coreIIParam v 1)-2*Real.pi]

def coreIIPrecondition (r : Plane) : Plane := ![-2*r 0-r 1/2, 6*r 0+r 1]
def coreIIRows (τ : Plane → ℝ) (v : Plane) : Plane := coreIIPrecondition (coreIIResidual τ v)

theorem coreIIPrecondition_zero {r : Plane} (h : coreIIPrecondition r = 0) : r=0 := by
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  simp only [coreIIPrecondition, Matrix.cons_val_zero, Matrix.cons_val_one, Pi.zero_apply] at h0 h1
  ext i
  fin_cases i
  · change r 0 = 0
    linarith only [h0,h1]
  · change r 1 = 0
    linarith only [h0,h1]

@[fun_prop] theorem coreIIParam_continuous : Continuous coreIIParam := by
  unfold coreIIParam intervalParam
  fun_prop

theorem coreIIStart_continuous : Continuous coreIIStart := by
  unfold coreIIStart
  simp only [chart_ii]
  fun_prop

theorem coreIIRows_continuousOn (τ : Plane → ℝ) (hτ : ContinuousOn τ (cube (Fin 2))) :
    ContinuousOn (coreIIRows τ) (cube (Fin 2)) := by
  have hq : ContinuousOn (fun v => coverFlow (τ v) (coreIIStart v)) (cube (Fin 2)) :=
    coverFlow.cont'.comp_continuousOn (hτ.prodMk coreIIStart_continuous.continuousOn)
  have hp := coreIIParam_continuous.continuousOn (s := cube (Fin 2))
  unfold coreIIRows coreIIPrecondition coreIIResidual
  fun_prop

theorem core_ii_closes_of_return_zero (v : Plane) (T : ℝ)
    (he : coreIIEvent (coverFlow T (coreIIStart v)) = Real.pi*(6-sectionC))
    (hr : coreIIResidual (fun _ => T) v = 0) :
    scaledFlow T (chart .ii (coreIIParam v)) =
      chart .ii (coreIIParam v) + scaledDeck (winding .ii) := by
  have h0 := congrFun hr 0
  have h1 := congrFun hr 1
  simp only [coreIIResidual, Matrix.cons_val_zero, Matrix.cons_val_one, Pi.zero_apply] at h0 h1
  have hc := pi_smul_scaledFlow T (chart .ii (coreIIParam v))
  have hc0 := congrFun hc 0
  have hc1 := congrFun hc 1
  have hc2 := congrFun hc 2
  change Real.pi * scaledFlow T (chart .ii (coreIIParam v)) 0 = coverFlow T (coreIIStart v) 0 at hc0
  change Real.pi * scaledFlow T (chart .ii (coreIIParam v)) 1 = coverFlow T (coreIIStart v) 1 at hc1
  change Real.pi * scaledFlow T (chart .ii (coreIIParam v)) 2 = coverFlow T (coreIIStart v) 2 at hc2
  change -(coverFlow T (coreIIStart v) 0+coverFlow T (coreIIStart v) 1-coverFlow T (coreIIStart v) 2) = _ at he
  have hq0 : scaledFlow T (chart .ii (coreIIParam v)) 0 = sectionC+coreIIParam v 0+coreIIParam v 1-2 := by
    apply mul_left_cancel₀ Real.pi_ne_zero
    nlinarith only [h0,h1,he,hc0]
  have hq1 : scaledFlow T (chart .ii (coreIIParam v)) 1 = -coreIIParam v 0-2 := by
    apply mul_left_cancel₀ Real.pi_ne_zero
    nlinarith only [h0,hc1]
  have hq2 : scaledFlow T (chart .ii (coreIIParam v)) 2 = coreIIParam v 1+2 := by
    apply mul_left_cancel₀ Real.pi_ne_zero
    nlinarith only [h1,hc2]
  have hout : scaledFlow T (chart .ii (coreIIParam v)) =
      ![sectionC+coreIIParam v 0+coreIIParam v 1-2, -coreIIParam v 0-2, coreIIParam v 1+2] := by
    ext i
    fin_cases i
    · exact hq0
    · exact hq1
    · exact hq2
  rw [hout]
  ext i
  fin_cases i <;> norm_num [chart_ii, scaledDeck, winding, Fin.ext_iff] <;> ring

theorem core_ii_exists_of_face_signs (τ : Plane → ℝ) {tL tU : ℝ}
    (hτ : ContinuousOn τ (cube (Fin 2))) (hp : 0 < tL)
    (ht : ∀ v ∈ cube (Fin 2), τ v ∈ Icc tL tU)
    (he : ∀ v ∈ cube (Fin 2), coreIIEvent (coverFlow (τ v) (coreIIStart v)) = Real.pi*(6-sectionC))
    (hlo : ∀ i, ∀ v ∈ cube (Fin 2), v i = -1 → coreIIRows τ v i ≤ 0)
    (hhi : ∀ i, ∀ v ∈ cube (Fin 2), v i = 1 → 0 ≤ coreIIRows τ v i) :
    ∃ m ∈ recordedFixedBox .ii, ∃ T ∈ Icc tL tU, 0 < T ∧
      scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) := by
  obtain ⟨v,hv,hzero⟩ := poincareMiranda_fin 2 (coreIIRows τ) (coreIIRows_continuousOn τ hτ) hlo hhi
  have hr : coreIIResidual τ v = 0 := coreIIPrecondition_zero (funext hzero)
  exact ⟨coreIIParam v,coreIIParam_mem hv,τ v,ht v hv,hp.trans_le (ht v hv).1,
    core_ii_closes_of_return_zero v (τ v) (he v hv) hr⟩

end ABCFlow.KAM
