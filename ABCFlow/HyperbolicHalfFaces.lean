/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicHalfWindow
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.HyperbolicHalf
open Set HyperbolicOrbit
def tilt : ℚ := (-2359459561404142198984507 : ℚ) / 2417851639229258349412352

def tiltedRow : RationalVector := fun i => (if i=0 then 1 else 0)-tilt*normalRow i
def tiltedConstant : ℚ := 3/4-tilt*eventConstant
def faceParameters (s : ℚ) : Fin 2 → RationalInterval :=
  ![RationalInterval.point s,RationalInterval.point 0]
def faceResidual (s : ℚ) : RationalInterval := DoubletonObservable.enclosure state127
  normalRow piHat eventConstant (fun _ => 0) (faceParameters s)
def faceTilt (s : ℚ) : RationalInterval := DoubletonObservable.enclosure state127
  tiltedRow piHat tiltedConstant (fun _ => 0) (faceParameters s)
def faceField : RationalInterval := rationalRowBox tiltedRow tightField
def faceValue (s : ℚ) : RationalInterval := (faceTilt s).add
  (faceField.mul ((faceResidual s).neg.dividePositive tightSpeedBox))

theorem face_parameters_mem (s : ℚ) : ∀ i, parameters (s : ℝ) i ∈ faceParameters s i := by
  intro i
  change ((faceParameters s i).lo : ℝ) ≤ parameters (s : ℝ) i ∧
    parameters (s : ℝ) i ≤ ((faceParameters s i).hi : ℝ)
  fin_cases i <;> norm_num [faceParameters,parameters,RationalInterval.point]

theorem tilted_row_apply (y : Space) : rationalRow tiltedRow y=y 0-(tilt : ℝ)*event y := by
  simp [tiltedRow,event,rationalRow_apply,Fin.sum_univ_three]
  ring

theorem tilted_hit_identity (y : Space) (he : event y=level) :
    rationalRow tiltedRow y+Real.pi*(tiltedConstant : ℝ)=y 0+3*Real.pi/4 := by
  rw [tilted_row_apply,he]
  have hc := event_constant
  simp only [tiltedConstant,Rat.cast_sub,Rat.cast_mul,Rat.cast_div,Rat.cast_ofNat]
  linear_combination (tilt : ℝ)*hc

theorem face_value_mem (s : ℚ) (hs : (s : ℝ) ∈ Icc (-1 : ℝ) 1) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : event (coverFlow t (source (s : ℝ)))=level) :
    coverFlow t (source (s : ℝ)) 0+3*Real.pi/4 ∈ faceValue s := by
  have hδ : (0 : ℝ) ≤ tightDelta := by exact_mod_cast (show 0 ≤ tightDelta by decide +kernel)
  have htt := abs_le.mp (event_tight (s : ℝ) hs t ht he)
  have hc : (centerTime : ℝ) ∈ Icc ((centerTime : ℝ)-tightDelta) ((centerTime : ℝ)+tightDelta) :=
    ⟨by linarith,by linarith⟩
  have ht' : t ∈ Icc ((centerTime : ℝ)-tightDelta) ((centerTime : ℝ)+tightDelta) :=
    ⟨by linarith [htt.1],by linarith [htt.2]⟩
  have hX := projected_mem (s : ℝ) hs normalRow eventConstant (faceParameters s) (face_parameters_mem s)
  have hZ := projected_mem (s : ℝ) hs tiltedRow tiltedConstant (faceParameters s) (face_parameters_mem s)
  have hX' : event (coverFlow (centerTime : ℝ) (source (s : ℝ)))-level ∈ faceResidual s := by
    change rationalRow normalRow (coverFlow (centerTime : ℝ) (source (s : ℝ)))+-level ∈ _
    rw [event_constant]
    simpa only [faceResidual] using! hX
  have hZ' : rationalRow tiltedRow (coverFlow (centerTime : ℝ) (source (s : ℝ))) -
      (-Real.pi*(tiltedConstant : ℝ)) ∈ faceTilt s := by
    simpa only [faceTilt,sub_neg_eq_add,neg_mul] using! hZ
  have hF (r : ℝ) (hr : r ∈ Icc ((centerTime : ℝ)-tightDelta) ((centerTime : ℝ)+tightDelta)) :
      ∀ i, field (coverFlow r (source (s : ℝ))) i ∈ tightField i := by
    apply tight_field_mem
    apply tight_window_mem (s : ℝ) hs r
    exact abs_le.mpr ⟨by linarith [hr.1],by linarith [hr.2]⟩
  have h := coverFlow_functional_event_observable_mem (source (s : ℝ)) event
    (rationalRow tiltedRow) hc ht' he hX' hZ'
    (fun r hr => rationalRowBox_mem normalRow (hF r hr))
    (fun r hr => rationalRowBox_mem tiltedRow (hF r hr)) (by decide +kernel)
  have hid := tilted_hit_identity (coverFlow t (source (s : ℝ))) he
  change rationalRow tiltedRow (coverFlow t (source (s : ℝ))) -
    (-Real.pi*(tiltedConstant : ℝ)) ∈ faceValue s at h
  simpa only [neg_mul,sub_neg_eq_add,hid] using h

theorem lower_face_negative (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : event (coverFlow t (source (-1)))=level) :
    coverFlow t (source (-1)) 0+3*Real.pi/4 < 0 := by
  have h := face_value_mem (-1) (by norm_num) t ht (by simpa using he)
  have hg : ((faceValue (-1)).hi : ℝ)<0 := by
    exact_mod_cast (show (faceValue (-1)).hi<0 by decide +kernel)
  simpa only [Rat.cast_neg,Rat.cast_one] using lt_of_le_of_lt h.2 hg

theorem upper_face_positive (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : event (coverFlow t (source 1))=level) :
    0 < coverFlow t (source 1) 0+3*Real.pi/4 := by
  have h := face_value_mem 1 (by norm_num) t ht (by simpa using he)
  have hg : (0 : ℝ)<(faceValue 1).lo := by
    exact_mod_cast (show 0<(faceValue 1).lo by decide +kernel)
  simpa only [Rat.cast_one] using lt_of_lt_of_le hg h.1
end ABCFlow.HyperbolicHalf
