/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideTrace
import ABCFlow.CorrelatedVariationalTime
import ABCFlow.HyperbolicShootingDerivative
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def delta : ℚ := (1 : ℚ) / 200
def finalBox : JetChecker.Box := ![⟨(-3285791176656233211730224643233207796395477 : ℚ) / 1393796574908163946345982392040522594123776, (-3282320443839185881252561813220427400974891 : ℚ) / 1393796574908163946345982392040522594123776⟩, ⟨(4449020228561726212226299484156435628903513 : ℚ) / 2787593149816327892691964784081045188247552, (4459204313596732300612294777793792593540007 : ℚ) / 2787593149816327892691964784081045188247552⟩, ⟨(17437822857295238839113606981305330819648597 : ℚ) / 2787593149816327892691964784081045188247552, (17441363403853707279937246856089503269139371 : ℚ) / 2787593149816327892691964784081045188247552⟩]
def windowBox : JetChecker.Box := fun i => (finalBox i).pad (2*delta)
def windowSin : Fin 3 → ScaledInterval := ![⟨-13317768973112096303, -12768217284968001363⟩, ⟨17904664122640285118, 18972760022196100019⟩, ⟨-694933271339361114, -302418189701247762⟩]
def windowCos : Fin 3 → ScaledInterval := ![⟨-13223189534608446753, -12862796723476580539⟩, ⟨-986121178359278885, -11216934698530189⟩, ⟨18433653713635107512, 18444263985765071270⟩]
def windowWinding : Fin 3 → ℤ := ![-1, 0, 1]
def windowReflect : Fin 3 → Bool := ![true, true, false]
def fieldBox : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (windowSin i).toRational 18446744073709551616)
  (fun i => (windowCos i).toRational 18446744073709551616)
def speedBox : RationalInterval := rationalRowBox normalRow fieldBox
def eventConstant : ℚ := (-283266265358917709 : ℚ) / 1152921504606846976
def nominalEventBox : RationalInterval := ⟨(-9249380610073832788692617355211981255589003071193234016738209319320437 : ℚ) / 38312388521647221458958675678757729590468478054590054400000000000000000000,(9249380618346183210654180941287137889857365839806988775285730734209909 : ℚ) / 38312388521647221458958675678757729590468478054590054400000000000000000000⟩

theorem final_box_mem (a : ℝ) (ha : a ∈ domain) :
    ∀ i, coverFlow (centerTime : ℝ) (physicalStart a) i ∈ finalBox i := by
  intro i
  have h := DoubletonObservable.mem state127 (Pi.single i 1) 0 0
    (fun _ => 0) wideParameters (final_mem a ha) (parameters_mem ha)
  have hi : (DoubletonObservable.enclosure state127 (Pi.single i 1) 0 0
      (fun _ => 0) wideParameters).Included (finalBox i) := by
    fin_cases i <;> decide +kernel
  have hh := RationalInterval.mem_of_included hi h
  have he : rationalRow (Pi.single i 1) (coverFlow (centerTime : ℝ) (physicalStart a)) =
      coverFlow (centerTime : ℝ) (physicalStart a) i := by
    rw [rationalRow_apply,Finset.sum_eq_single i]
    · simp only [Pi.single_eq_same,Rat.cast_one,one_mul]
    · intro j _ hj
      simp only [Pi.single_eq_of_ne hj,Rat.cast_zero,zero_mul]
    · simp
  rw [he] at hh
  simpa only [Rat.cast_zero,zero_mul,Finset.sum_const_zero,add_zero,mul_zero] using hh

theorem nominal_event_mem (a : ℝ) (ha : a ∈ domain) :
    event (coverFlow (centerTime : ℝ) (physicalStart a))-level ∈ nominalEventBox := by
  have h := DoubletonObservable.mem state127 normalRow HyperbolicHalf.piHat eventConstant
    (fun _ => 0) wideParameters (final_mem a ha) (parameters_mem ha)
  have hh := RationalInterval.mem_of_included
    (show (DoubletonObservable.enclosure state127 normalRow HyperbolicHalf.piHat eventConstant
      (fun _ => 0) wideParameters).Included nominalEventBox by decide +kernel) h
  have hc : Real.pi*(eventConstant : ℝ) = -level := by
    norm_num [eventConstant,level,event,rationalRow_apply,normalRow,target,
      Fin.sum_univ_three,Matrix.cons_val_two,Matrix.vecHead,Matrix.vecTail]
    ring
  simpa only [Rat.cast_zero,zero_mul,Finset.sum_const_zero,add_zero,hc,sub_eq_add_neg,event] using hh

theorem window_mem (a : ℝ) (ha : a ∈ domain) (t : ℝ)
    (ht : |t-(centerTime : ℝ)| ≤ (delta : ℝ)) :
    ∀ i, coverFlow t (physicalStart a) i ∈ windowBox i :=
  LocalEventAcceleration.local_position_mem (final_box_mem a ha) ht

theorem windowSin_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (windowBox i) (windowWinding i) (windowReflect i)).Included
      ((windowSin i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (windowBox i) (windowWinding i)
    (windowReflect i) (windowSin i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem windowCos_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (windowBox i) (windowWinding i) (windowReflect i)).Included
      ((windowCos i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (windowBox i) (windowWinding i)
    (windowReflect i) (windowCos i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem field_mem (a : ℝ) (ha : a ∈ domain) (t : ℝ)
    (ht : |t-(centerTime : ℝ)| ≤ (delta : ℝ)) :
    ∀ i, field (coverFlow t (physicalStart a)) i ∈ fieldBox i := by
  have hs (i : Fin 3) := RationalInterval.mem_of_included (windowSin_included i)
    (TrigInterval.reducedSin_mem 32 (window_mem a ha t ht i) (windowWinding i) (windowReflect i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (windowCos_included i)
    (TrigInterval.reducedCos_mem 32 (window_mem a ha t ht i) (windowWinding i) (windowReflect i))
  exact LocalEventAcceleration.field_mem hs hc

theorem speed_mem (a : ℝ) (ha : a ∈ domain) (t : ℝ)
    (ht : |t-(centerTime : ℝ)| ≤ (delta : ℝ)) :
    event (field (coverFlow t (physicalStart a))) ∈ speedBox :=
  rationalRowBox_mem normalRow (field_mem a ha t ht)
theorem speed_pos : 0 < speedBox.lo := by decide +kernel

def timeWindow : Set ℝ := Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)
theorem window_abs {t : ℝ} (ht : t ∈ timeWindow) : |t-(centerTime : ℝ)| ≤ (delta : ℝ) := by
  exact abs_le.mpr ⟨by linarith [ht.1],by linarith [ht.2]⟩

theorem common_crossing (a : ℝ) (ha : a ∈ domain) :
    ∃! t, t ∈ timeWindow ∧ event (coverFlow t (physicalStart a))=level := by
  apply coverFlow_functional_centered_crossing (physicalStart a) event
    (centerTime : ℝ) (delta : ℝ) level (speedBox.lo : ℝ)
  · norm_num [delta]
  · exact Rat.cast_pos.mpr speed_pos
  · have h := TrigInterval.abs_le_magnitude (nominal_event_mem a ha)
    exact h.trans (by exact_mod_cast
      (show TrigInterval.magnitude nominalEventBox ≤ speedBox.lo*delta by decide +kernel))
  · intro t ht
    exact (speed_mem a ha t (window_abs ht)).1

def ratioBox : RationalInterval := (fieldBox 0).dividePositive speedBox
def rowBox (i : Fin 3) : RationalInterval :=
  (RationalInterval.point (if i=0 then 1 else 0)).add
    ((ratioBox.mul (RationalInterval.point (normalRow i))).neg)
theorem slope_gate : 0 <
    (CorrelatedVariationalTime.candidate rowBox state127.remainderFrame tangent126.outputBox delta).lo := by
  decide +kernel

theorem shootingSlope_pos (a : ℝ) (ha : a ∈ domain) (t : ℝ)
    (ht : t ∈ timeWindow) : 0 < shootingSlope t a := by
  let f := field (coverFlow t (physicalStart a))
  let r : Fin 3 → ℝ := fun i => (if i=0 then 1 else 0)-f 0/event f*(normalRow i : ℝ)
  have hr : ∀ i, r i ∈ rowBox i := by
    intro i
    have hratio : f 0/event f ∈ ratioBox :=
      RationalInterval.dividePositive_mem speed_pos (field_mem a ha t (window_abs ht) 0)
        (speed_mem a ha t (window_abs ht))
    have h := RationalInterval.add_mem (RationalInterval.mem_point (if i=0 then 1 else 0))
      (RationalInterval.neg_mem (RationalInterval.mul_mem hratio
        (RationalInterval.mem_point (normalRow i))))
    by_cases hi : i=0 <;> simpa [r,rowBox,hi,sub_eq_add_neg] using h
  have h := CorrelatedVariationalTime.row_time_mem (physicalStart a) plusDirection
    rowBox state127.remainderFrame tangent126.outputBox r hr (tangent_frame_mem a ha)
    (by decide +kernel : 0 ≤ delta) (by decide +kernel : delta < 1/2) (window_abs ht)
  have hp := (Rat.cast_pos.mpr slope_gate).trans_le h.1
  have heq : shootingSlope t a =
      ∑ i, r i*flowDerivative t (physicalStart a) plusDirection i := by
    simp [shootingSlope,r,f,event,rationalRow_apply,Fin.sum_univ_three]
    ring
  rw [heq]
  exact hp
end ABCFlow.HyperbolicWide
