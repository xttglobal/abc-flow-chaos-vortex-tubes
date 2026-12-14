/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIC0.Family.Window
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.KAMCoreIIC0.Family
open Set KAM PlanarLoop
def faceParameters (i : Fin 2) (s : ℚ) : Fin 2 → RationalInterval :=
  fun j => if j=i then RationalInterval.point s else sourceParameters j

theorem face_parameters_mem (v : Plane) (hv : v ∈ cube (Fin 2))
    (i : Fin 2) (s : ℚ) (he : v i = (s : ℝ)) : ∀ j, v j ∈ faceParameters i s j := by
  intro j
  by_cases h : j=i
  · subst j
    simpa only [faceParameters, if_pos rfl, if_true, he] using RationalInterval.mem_point s
  · simpa only [faceParameters, if_neg h] using parameters_mem hv j

theorem residual_parameters_mem (v : Plane) (hv : v ∈ cube (Fin 2))
    (P : Fin 2 → RationalInterval) (hP : ∀ j, v j ∈ P j) :
    coreIIEvent (coverFlow (centerTime : ℝ) (coreIIStart v))-Real.pi*(6-sectionC) ∈
      DoubletonObservable.enclosure state199 eventRow piHat ((-4962291249418181 : ℚ) / 1125899906842624) (fun _ => 0) P := by
  have h := projected_mem v hv eventRow ((-4962291249418181 : ℚ) / 1125899906842624) (fun _ => 0) P hP
  rw [event_eq]
  convert! h using 1 <;> norm_num [sectionC] <;> ring

def row0 : RationalVector := ![(-1880747971522323143 : ℚ) / 1152921504606846976, (425095037691370809 : ℚ) / 1152921504606846976, (1304287219218899655 : ℚ) / 1152921504606846976]
def constant0 : ℚ := (-3962760294627144701068492818721827 : ℚ) / 1298074214633706907132624082305024
def coeff0 : Fin 2 → ℚ := ![(725 : ℚ) / 140737488355328, (31207 : ℚ) / 9007199254740992]
def rowValue0 (P : Fin 2 → RationalInterval) : RationalInterval :=
  (DoubletonObservable.enclosure state199 row0 piHat constant0 coeff0 P).add
    ((rationalRowBox row0 fieldBox).mul
      ((DoubletonObservable.enclosure state199 eventRow piHat ((-4962291249418181 : ℚ) / 1125899906842624) (fun _ => 0) P).neg.dividePositive speedBox))

theorem row0_identity (v : Plane) (t : ℝ)
    (he : coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC)) :
    coreIIRows (fun _ => t) v 0 = rationalRow row0 (coverFlow t (coreIIStart v)) +
      Real.pi*((constant0 : ℝ)+∑ j, (coeff0 j : ℝ)*v j) := by
  change -(coverFlow t (coreIIStart v) 0+coverFlow t (coreIIStart v) 1-
    coverFlow t (coreIIStart v) 2) = _ at he
  norm_num [coreIIRows, coreIIPrecondition, coreIIResidual, coreIIParam, intervalParam,
    recordedFixedA, recordedFixedB, sectionC, rationalRow_apply, row0, constant0, coeff0,
    Fin.sum_univ_two, Fin.sum_univ_three, Matrix.cons_val_two] at he ⊢
  linear_combination (norm := ring_nf!) ((-1880747971522323143 : ℝ) / 1152921504606846976) * he

theorem row0_event_mem (v : Plane) (hv : v ∈ cube (Fin 2))
    (P : Fin 2 → RationalInterval) (hP : ∀ j, v j ∈ P j) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC)) :
    coreIIRows (fun _ => t) v 0 ∈ rowValue0 P := by
  have hd : (0 : ℝ) ≤ delta := by exact_mod_cast (show 0 ≤ delta by decide +kernel)
  have hz : rationalRow row0 (coverFlow (centerTime : ℝ) (coreIIStart v)) -
      (-Real.pi*((constant0 : ℝ)+∑ j, (coeff0 j : ℝ)*v j)) ∈
      DoubletonObservable.enclosure state199 row0 piHat constant0 coeff0 P := by
    simpa only [neg_mul, sub_neg_eq_add] using projected_mem v hv row0 constant0 coeff0 P hP
  have h := coverFlow_functional_event_observable_mem (coreIIStart v) coreIIEvent (rationalRow row0)
    (show (centerTime : ℝ) ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)
      from ⟨by linarith,by linarith⟩) ht he (residual_parameters_mem v hv P hP) hz
    (fun r hr => speed_mem v hv r hr)
    (fun r hr => rationalRowBox_mem row0 (field_mem v hv r hr)) (by decide +kernel)
  rw [row0_identity v t he]
  simpa [rowValue0, neg_mul, sub_neg_eq_add] using h

theorem row0_lower (v : Plane) (hv : v ∈ cube (Fin 2)) (hface : v 0 = -1)
    (t : ℝ) (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC)) : coreIIRows (fun _ => t) v 0 ≤ 0 := by
  have hp := face_parameters_mem v hv 0 (-1) (by simpa using hface)
  have h := row0_event_mem v hv (faceParameters 0 (-1)) hp t ht he
  have hn : (rowValue0 (faceParameters 0 (-1))).hi ≤ 0 := by decide +kernel
  exact h.2.trans (by exact_mod_cast hn)

theorem row0_upper (v : Plane) (hv : v ∈ cube (Fin 2)) (hface : v 0 = 1)
    (t : ℝ) (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC)) : 0 ≤ coreIIRows (fun _ => t) v 0 := by
  have hp := face_parameters_mem v hv 0 1 (by simpa using hface)
  have h := row0_event_mem v hv (faceParameters 0 1) hp t ht he
  have hn : 0 ≤ (rowValue0 (faceParameters 0 1)).lo := by decide +kernel
  exact (show (0 : ℝ) ≤ ((rowValue0 (faceParameters 0 1)).lo : ℝ) by exact_mod_cast hn).trans h.1

def row1 : RationalVector := ![(5252777309903651601 : ℚ) / 1152921504606846976, (-1664751717737430255 : ℚ) / 1152921504606846976, (-4099855805296804625 : ℚ) / 1152921504606846976]
def constant1 : ℚ := (11660085606129127242455120081574677 : ℚ) / 1298074214633706907132624082305024
def coeff1 : Fin 2 → ℚ := ![(-2175 : ℚ) / 140737488355328, (-31207 : ℚ) / 4503599627370496]
def rowValue1 (P : Fin 2 → RationalInterval) : RationalInterval :=
  (DoubletonObservable.enclosure state199 row1 piHat constant1 coeff1 P).add
    ((rationalRowBox row1 fieldBox).mul
      ((DoubletonObservable.enclosure state199 eventRow piHat ((-4962291249418181 : ℚ) / 1125899906842624) (fun _ => 0) P).neg.dividePositive speedBox))

theorem row1_identity (v : Plane) (t : ℝ)
    (he : coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC)) :
    coreIIRows (fun _ => t) v 1 = rationalRow row1 (coverFlow t (coreIIStart v)) +
      Real.pi*((constant1 : ℝ)+∑ j, (coeff1 j : ℝ)*v j) := by
  change -(coverFlow t (coreIIStart v) 0+coverFlow t (coreIIStart v) 1-
    coverFlow t (coreIIStart v) 2) = _ at he
  norm_num [coreIIRows, coreIIPrecondition, coreIIResidual, coreIIParam, intervalParam,
    recordedFixedA, recordedFixedB, sectionC, rationalRow_apply, row1, constant1, coeff1,
    Fin.sum_univ_two, Fin.sum_univ_three, Matrix.cons_val_two] at he ⊢
  linear_combination (norm := ring_nf!) ((5252777309903651601 : ℝ) / 1152921504606846976) * he

theorem row1_event_mem (v : Plane) (hv : v ∈ cube (Fin 2))
    (P : Fin 2 → RationalInterval) (hP : ∀ j, v j ∈ P j) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC)) :
    coreIIRows (fun _ => t) v 1 ∈ rowValue1 P := by
  have hd : (0 : ℝ) ≤ delta := by exact_mod_cast (show 0 ≤ delta by decide +kernel)
  have hz : rationalRow row1 (coverFlow (centerTime : ℝ) (coreIIStart v)) -
      (-Real.pi*((constant1 : ℝ)+∑ j, (coeff1 j : ℝ)*v j)) ∈
      DoubletonObservable.enclosure state199 row1 piHat constant1 coeff1 P := by
    simpa only [neg_mul, sub_neg_eq_add] using projected_mem v hv row1 constant1 coeff1 P hP
  have h := coverFlow_functional_event_observable_mem (coreIIStart v) coreIIEvent (rationalRow row1)
    (show (centerTime : ℝ) ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)
      from ⟨by linarith,by linarith⟩) ht he (residual_parameters_mem v hv P hP) hz
    (fun r hr => speed_mem v hv r hr)
    (fun r hr => rationalRowBox_mem row1 (field_mem v hv r hr)) (by decide +kernel)
  rw [row1_identity v t he]
  simpa [rowValue1, neg_mul, sub_neg_eq_add] using h

theorem row1_lower (v : Plane) (hv : v ∈ cube (Fin 2)) (hface : v 1 = -1)
    (t : ℝ) (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC)) : coreIIRows (fun _ => t) v 1 ≤ 0 := by
  have hp := face_parameters_mem v hv 1 (-1) (by simpa using hface)
  have h := row1_event_mem v hv (faceParameters 1 (-1)) hp t ht he
  have hn : (rowValue1 (faceParameters 1 (-1))).hi ≤ 0 := by decide +kernel
  exact h.2.trans (by exact_mod_cast hn)

theorem row1_upper (v : Plane) (hv : v ∈ cube (Fin 2)) (hface : v 1 = 1)
    (t : ℝ) (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC)) : 0 ≤ coreIIRows (fun _ => t) v 1 := by
  have hp := face_parameters_mem v hv 1 1 (by simpa using hface)
  have h := row1_event_mem v hv (faceParameters 1 1) hp t ht he
  have hn : 0 ≤ (rowValue1 (faceParameters 1 1)).lo := by decide +kernel
  exact (show (0 : ℝ) ≤ ((rowValue1 (faceParameters 1 1)).lo : ℝ) by exact_mod_cast hn).trans h.1
end ABCFlow.KAMCoreIIC0.Family
