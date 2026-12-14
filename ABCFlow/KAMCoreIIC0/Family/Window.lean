/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIC0.Family.Trace
import ABCFlow.FunctionalCenteredShooting
import ABCFlow.ScaledTrigInterval
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.KAMCoreIIC0.Family
open Set KAM PlanarLoop
def finalBox : JetChecker.Box := ![⟨(-385577002017796107574303726216389317 : ℚ) / 332306998946228968225951765070086144, (-1542308007974979145258979983138102403 : ℚ) / 1329227995784915872903807060280344576⟩, ⟨(-737014109973309017019848952159475795 : ℚ) / 166153499473114484112975882535043072, (-2948056439846019298014464439932626357 : ℚ) / 664613997892457936451903530140172288⟩, ⟨(10966409508275181464083193288948957539 : ℚ) / 1329227995784915872903807060280344576, (2741602377107231860287059802303293013 : ℚ) / 332306998946228968225951765070086144⟩]
def delta : ℚ := (1 : ℚ) / 100000000
def window : JetChecker.Box := fun i => (finalBox i).pad (2*delta)
def windowWinding : Fin 3 → ℤ := ![0, -1, 1]
def windowReflect : Fin 3 → Bool := ![false, true, true]
def sinBox : Fin 3 → ScaledInterval := ![⟨-961465, -961464⟩, ⟨1008705, 1008706⟩, ⟨967335, 967336⟩]
def cosBox : Fin 3 → ScaledInterval := ![⟨418445, 418447⟩, ⟨-286400, -286398⟩, ⟨-404689, -404688⟩]
def fieldBox : JetChecker.Box := ![⟨(680935 : ℚ) / 1048576, (340469 : ℚ) / 524288⟩, ⟨(-683077 : ℚ) / 524288, (-170769 : ℚ) / 131072⟩, ⟨(713575 : ℚ) / 524288, (1427153 : ℚ) / 1048576⟩]
def eventRow : RationalVector := ![-1,-1,1]
def speedBox : RationalInterval := rationalRowBox eventRow fieldBox
def residualBox : RationalInterval := DoubletonObservable.enclosure state199 eventRow piHat
  ((-4962291249418181 : ℚ) / 1125899906842624) (fun _ => 0) sourceParameters

theorem final_box_mem (v : Plane) (hv : v ∈ cube (Fin 2)) :
    ∀ i, coverFlow (centerTime : ℝ) (coreIIStart v) i ∈ finalBox i := by
  intro i
  fin_cases i
  · have h := projected_mem v hv ![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1] 0 (fun _ => 0) sourceParameters (parameters_mem hv)
    apply RationalInterval.mem_of_included (by decide +kernel) (I :=
      DoubletonObservable.enclosure state199 ![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1] piHat 0 (fun _ => 0) sourceParameters)
    simpa [rationalRow_apply, Fin.sum_univ_three] using h
  · have h := projected_mem v hv ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1] 0 (fun _ => 0) sourceParameters (parameters_mem hv)
    apply RationalInterval.mem_of_included (by decide +kernel) (I :=
      DoubletonObservable.enclosure state199 ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1] piHat 0 (fun _ => 0) sourceParameters)
    simpa [rationalRow_apply, Fin.sum_univ_three] using h
  · have h := projected_mem v hv ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1] 0 (fun _ => 0) sourceParameters (parameters_mem hv)
    apply RationalInterval.mem_of_included (by decide +kernel) (I :=
      DoubletonObservable.enclosure state199 ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1] piHat 0 (fun _ => 0) sourceParameters)
    simpa [rationalRow_apply, Fin.sum_univ_three] using h
theorem window_mem (v : Plane) (hv : v ∈ cube (Fin 2)) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)) :
    ∀ i, coverFlow t (coreIIStart v) i ∈ window i := by
  have hd : |t-(centerTime : ℝ)| ≤ (delta : ℝ) :=
    abs_le.mpr ⟨by linarith [ht.1], by linarith [ht.2]⟩
  exact fun i => coverFlow_time_pad_mem (coreIIStart v) i hd (final_box_mem v hv i)
theorem sin_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (window i) (windowWinding i) (windowReflect i)).Included
      ((sinBox i).toRational 1048576) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (window i) (windowWinding i) (windowReflect i)
    (sinBox i) (by decide +kernel : 0 < 1048576)).mpr
  fin_cases i <;> decide +kernel
theorem cos_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (window i) (windowWinding i) (windowReflect i)).Included
      ((cosBox i).toRational 1048576) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (window i) (windowWinding i) (windowReflect i)
    (cosBox i) (by decide +kernel : 0 < 1048576)).mpr
  fin_cases i <;> decide +kernel
theorem field_mem (v : Plane) (hv : v ∈ cube (Fin 2)) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)) :
    ∀ i, field (coverFlow t (coreIIStart v)) i ∈ fieldBox i := by
  have hs (j : Fin 3) := RationalInterval.mem_of_included (sin_included j)
    (TrigInterval.reducedSin_mem 32 (window_mem v hv t ht j) (windowWinding j) (windowReflect j))
  have hc (j : Fin 3) := RationalInterval.mem_of_included (cos_included j)
    (TrigInterval.reducedCos_mem 32 (window_mem v hv t ht j) (windowWinding j) (windowReflect j))
  intro i
  fin_cases i
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 2) (hc 1))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 0) (hc 2))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 1) (hc 0))

theorem event_eq : coreIIEvent = rationalRow eventRow := by
  apply ContinuousLinearMap.ext
  intro y
  simp [coreIIEvent, normal, eventRow, rationalRow_apply, Fin.sum_univ_three]
  ring

theorem residual_mem (v : Plane) (hv : v ∈ cube (Fin 2)) :
    coreIIEvent (coverFlow (centerTime : ℝ) (coreIIStart v))-Real.pi*(6-sectionC) ∈ residualBox := by
  have h := projected_mem v hv eventRow ((-4962291249418181 : ℚ) / 1125899906842624) (fun _ => 0)
    sourceParameters (parameters_mem hv)
  rw [event_eq]
  convert! h using 1 <;> norm_num [sectionC] <;> ring
theorem speed_mem (v : Plane) (hv : v ∈ cube (Fin 2)) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)) :
    coreIIEvent (field (coverFlow t (coreIIStart v))) ∈ speedBox := by
  rw [event_eq]
  exact rationalRowBox_mem eventRow (field_mem v hv t ht)

theorem crossing (v : Plane) (hv : v ∈ cube (Fin 2)) :
    ∃! t, t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta) ∧
      coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC) := by
  apply coverFlow_functional_centered_crossing (coreIIStart v) coreIIEvent
    (centerTime : ℝ) (delta : ℝ) (Real.pi*(6-sectionC)) (speedBox.lo : ℝ)
  · exact_mod_cast (show 0 ≤ delta by decide +kernel)
  · exact_mod_cast (show 0 < speedBox.lo by decide +kernel)
  · have h := TrigInterval.abs_le_magnitude (residual_mem v hv)
    have hm : TrigInterval.magnitude residualBox ≤ speedBox.lo*delta := by decide +kernel
    exact h.trans (by exact_mod_cast hm)
  · intro t ht
    exact (speed_mem v hv t ht).1

theorem period_mem (v : Plane) (hv : v ∈ cube (Fin 2)) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC)) :
    t ∈ (⟨1238586462630/100000000000,1238586462637/100000000000⟩ : RationalInterval) := by
  have hd : (0 : ℝ) ≤ delta := by exact_mod_cast (show 0 ≤ delta by decide +kernel)
  have h := coverFlow_functional_event_delta_mem (coreIIStart v) coreIIEvent
    (show (centerTime : ℝ) ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)
      from ⟨by linarith,by linarith⟩) ht he (residual_mem v hv)
    (fun r hr => speed_mem v hv r hr) (by decide +kernel)
  have ht' := RationalInterval.add_mem (RationalInterval.mem_point centerTime) h
  have hi : ((RationalInterval.point centerTime).add (residualBox.neg.dividePositive speedBox)).Included
      (⟨1238586462630/100000000000,1238586462637/100000000000⟩ : RationalInterval) := by decide +kernel
  convert! RationalInterval.mem_of_included hi ht' using 1 <;> ring
end ABCFlow.KAMCoreIIC0.Family
