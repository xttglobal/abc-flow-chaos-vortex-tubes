/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TransportedSpatialError
import ABCFlow.TransportedThirdVariationalChecker

/-! Rational full-source-displacement pads for transported higher jets.
All input boxes enclose actual vectors in world coordinates and use the
coordinate sup norm. The displacement box must cover the entire source offset.
-/

set_option autoImplicit false
namespace ABCFlow.RationalTransportedSpatialError
open JetChecker TimeTaylor VariationalChecker

def d2 (r : ℚ) : ℚ := r * (1 / (1-r) + r / (1-r)^2)
def d3 (r : ℚ) : ℚ := r * (1+r) / (1-r)^3
def d4 (r : ℚ) : ℚ := r * (1+4*r+r^2) / (1-r)^4

theorem majorants_le {T : Interval} (hT : TrigInterval.magnitude T < 1/2)
    {t : ℝ} (ht : t ∈ T) :
    |t| < 1/2 ∧
    secondTail 0 (2*|t|) ≤ (d2 (2*TrigInterval.magnitude T) : ℝ) ∧
    thirdSpatialMajorant (2*|t|) ≤ (d3 (2*TrigInterval.magnitude T) : ℝ) ∧
    fourthSpatialMajorant (2*|t|) ≤ (d4 (2*TrigInterval.magnitude T) : ℝ) := by
  have hm : (TrigInterval.magnitude T : ℝ) < 1/2 := by
    have h : (TrigInterval.magnitude T : ℝ) < ((1/2 : ℚ) : ℝ) := Rat.cast_lt.mpr hT
    norm_num at h ⊢
    exact h
  have ha := TrigInterval.abs_le_magnitude ht
  have hr : 2*(TrigInterval.magnitude T : ℝ) < 1 := by linarith
  have hab : 2*|t| ≤ 2*(TrigInterval.magnitude T : ℝ) := by linarith
  refine ⟨ha.trans_lt hm, ?_, ?_, ?_⟩
  · simpa [d2, secondTail] using secondTail_mono 0 (by positivity) hab hr
  · simpa [d3, thirdSpatialMajorant] using thirdSpatialMajorant_mono (by positivity) hab hr
  · simpa [d4, fourthSpatialMajorant] using fourthSpatialMajorant_mono (by positivity) hab hr

def secondRadius (T : Interval) (D U V H : Box) : ℚ :=
  boxMagnitude D * (d3 (2*TrigInterval.magnitude T) * (boxMagnitude U * boxMagnitude V) +
    d2 (2*TrigInterval.magnitude T) * boxMagnitude H)

def thirdRadius (T : Interval) (D U V W Huv Huw Hvw Q : Box) : ℚ :=
  boxMagnitude D * (d4 (2*TrigInterval.magnitude T) *
    (boxMagnitude U * (boxMagnitude V * boxMagnitude W)) +
    d3 (2*TrigInterval.magnitude T) * (boxMagnitude Huv * boxMagnitude W +
      boxMagnitude V * boxMagnitude Huw + boxMagnitude U * boxMagnitude Hvw) +
    d2 (2*TrigInterval.magnitude T) * boxMagnitude Q)

private theorem norm_product_le {U V : Box} {u v : Space}
    (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) :
    ‖u‖ * ‖v‖ ≤ (boxMagnitude U : ℝ) * (boxMagnitude V : ℝ) :=
  mul_le_mul (norm_le_boxMagnitude hu) (norm_le_boxMagnitude hv) (norm_nonneg _)
    ((norm_nonneg _).trans (norm_le_boxMagnitude hu))

theorem second_radius_le {T : Interval} (hT : TrigInterval.magnitude T < 1/2)
    {t : ℝ} (ht : t ∈ T) {D U V H : Box} {δ u v h : Space}
    (hδ : ∀ i, δ i ∈ D i) (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i)
    (hh : ∀ i, h i ∈ H i) :
    ‖δ‖ * (thirdSpatialMajorant (2*|t|) * (‖u‖*‖v‖) +
      secondTail 0 (2*|t|) * ‖h‖) ≤ (secondRadius T D U V H : ℝ) := by
  obtain ⟨htime, h2, h3, _⟩ := majorants_le hT ht
  have hr : 2*|t| < 1 := by linarith
  have hb2 := secondTail_nonneg 0 (show 0 ≤ 2*|t| by positivity) hr
  have hb3 := thirdSpatialMajorant_nonneg (show 0 ≤ 2*|t| by positivity) hr
  have hp3 := mul_le_mul h3 (norm_product_le hu hv) (by positivity) (hb3.trans h3)
  have hp2 := mul_le_mul h2 (norm_le_boxMagnitude hh) (norm_nonneg _) (hb2.trans h2)
  have h := mul_le_mul (norm_le_boxMagnitude hδ) (add_le_add hp3 hp2)
    (show 0 ≤ thirdSpatialMajorant (2*|t|)*(‖u‖*‖v‖) + secondTail 0 (2*|t|)*‖h‖ by positivity)
    ((norm_nonneg _).trans (norm_le_boxMagnitude hδ))
  simpa only [secondRadius, Rat.cast_mul, Rat.cast_add] using h

theorem third_radius_le {T : Interval} (hT : TrigInterval.magnitude T < 1/2)
    {t : ℝ} (ht : t ∈ T) {D U V W Huv Huw Hvw Q : Box} {δ u v w huv huw hvw q : Space}
    (hδ : ∀ i, δ i ∈ D i) (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i)
    (hw : ∀ i, w i ∈ W i) (hhuv : ∀ i, huv i ∈ Huv i) (hhuw : ∀ i, huw i ∈ Huw i)
    (hhvw : ∀ i, hvw i ∈ Hvw i) (hq : ∀ i, q i ∈ Q i) :
    ‖δ‖ * (fourthSpatialMajorant (2*|t|) * (‖u‖*(‖v‖*‖w‖)) +
      thirdSpatialMajorant (2*|t|) * (‖huv‖*‖w‖ + ‖v‖*‖huw‖ + ‖u‖*‖hvw‖) +
      secondTail 0 (2*|t|) * ‖q‖) ≤ (thirdRadius T D U V W Huv Huw Hvw Q : ℝ) := by
  obtain ⟨htime, h2, h3, h4⟩ := majorants_le hT ht
  have hr : 2*|t| < 1 := by linarith
  have hb2 := secondTail_nonneg 0 (show 0 ≤ 2*|t| by positivity) hr
  have hb3 := thirdSpatialMajorant_nonneg (show 0 ≤ 2*|t| by positivity) hr
  have hb4 := fourthSpatialMajorant_nonneg (show 0 ≤ 2*|t| by positivity) hr
  have huvprod := mul_le_mul (norm_le_boxMagnitude hu) (norm_product_le hv hw)
    (by positivity) ((norm_nonneg _).trans (norm_le_boxMagnitude hu))
  have hmixed := add_le_add (add_le_add (norm_product_le hhuv hw) (norm_product_le hv hhuw))
    (norm_product_le hu hhvw)
  have hp4 := mul_le_mul h4 huvprod (by positivity) (hb4.trans h4)
  have hp3 := mul_le_mul h3 hmixed (by positivity) (hb3.trans h3)
  have hp2 := mul_le_mul h2 (norm_le_boxMagnitude hq) (norm_nonneg _) (hb2.trans h2)
  have h := mul_le_mul (norm_le_boxMagnitude hδ) (add_le_add (add_le_add hp4 hp3) hp2)
    (show 0 ≤ fourthSpatialMajorant (2*|t|)*(‖u‖*(‖v‖*‖w‖)) +
      thirdSpatialMajorant (2*|t|)*(‖huv‖*‖w‖ + ‖v‖*‖huw‖ + ‖u‖*‖hvw‖) +
      secondTail 0 (2*|t|)*‖q‖ by positivity)
    ((norm_nonneg _).trans (norm_le_boxMagnitude hδ))
  simpa only [thirdRadius, Rat.cast_mul, Rat.cast_add] using h

theorem second_pad_mem (a : RationalVector) (x : Space)
    {T : Interval} (hT : TrigInterval.magnitude T < 1/2) {t : ℝ} (ht : t ∈ T)
    {D U V H : Box} {δ u v h : Space}
    (hδ : ∀ i, δ i ∈ D i) (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i)
    (hh : ∀ i, h i ∈ H i) {I : Interval}
    (hI : rationalRow a (transportedSecondImage t x u v h) ∈ I) :
    rationalRow a (transportedSecondImage t (x+δ) u v h) ∈
      I.pad (rowMagnitude a * secondRadius T D U V H) := by
  apply RationalInterval.pad_mem hI
  have ha : 0 ≤ (rowMagnitude a : ℝ) := by exact_mod_cast rowMagnitude_nonneg a
  have he := transportedSecondImage_projected_spatial_error a x δ u v h (majorants_le hT ht).1
  exact he.trans (by simpa only [Rat.cast_mul] using
    mul_le_mul_of_nonneg_left (second_radius_le hT ht hδ hu hv hh) ha)

theorem third_pad_mem (a : RationalVector) (x : Space)
    {T : Interval} (hT : TrigInterval.magnitude T < 1/2) {t : ℝ} (ht : t ∈ T)
    {D U V W Huv Huw Hvw Q : Box} {δ u v w huv huw hvw q : Space}
    (hδ : ∀ i, δ i ∈ D i) (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i)
    (hw : ∀ i, w i ∈ W i) (hhuv : ∀ i, huv i ∈ Huv i) (hhuw : ∀ i, huw i ∈ Huw i)
    (hhvw : ∀ i, hvw i ∈ Hvw i) (hq : ∀ i, q i ∈ Q i) {I : Interval}
    (hI : rationalRow a (transportedThirdImage t x u v w huv huw hvw q) ∈ I) :
    rationalRow a (transportedThirdImage t (x+δ) u v w huv huw hvw q) ∈
      I.pad (rowMagnitude a * thirdRadius T D U V W Huv Huw Hvw Q) := by
  apply RationalInterval.pad_mem hI
  have ha : 0 ≤ (rowMagnitude a : ℝ) := by exact_mod_cast rowMagnitude_nonneg a
  have he := transportedThirdImage_projected_spatial_error a x δ u v w huv huw hvw q
    (majorants_le hT ht).1
  exact he.trans (by simpa only [Rat.cast_mul] using
    mul_le_mul_of_nonneg_left (third_radius_le hT ht hδ hu hv hw hhuv hhuw hhvw hq) ha)

end ABCFlow.RationalTransportedSpatialError

