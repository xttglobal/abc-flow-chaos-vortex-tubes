/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.CircleGrid

/-! A changed circle-grid label forces proximity to an actual grid endpoint.
The seam is treated as an endpoint, with no assumption excluding it. -/
noncomputable section
open MeasureTheory Set
open scoped BigOperators ENNReal
namespace Foundations.Entropy.CircleGrid
variable (δ : ℝ) [Fact (0 < δ)]

theorem dist_to_real_le (u : AddCircle δ) (b : ℝ) :
    dist u (b : AddCircle δ) ≤ |phase δ u-b| := by
  calc
    _ = dist ((phase δ u : ℝ) : AddCircle δ) (b : AddCircle δ) := by rw [coe_phase]
    _ = ‖((phase δ u-b : ℝ) : AddCircle δ)‖ := by rw [dist_eq_norm]; rfl
    _ ≤ ‖phase δ u-b‖ := QuotientAddGroup.norm_mk_le_norm
    _ = _ := Real.norm_eq_abs _

/-- The rightmost endpoint δ represents the same actual boundary as zero. -/
theorem exists_endpoint (m : ℕ) (hm : 0 < m) (i : ℕ) (hi : i ≤ m) :
    ∃ j : Fin m, representative δ m j = ((δ*i/m : ℝ) : AddCircle δ) := by
  by_cases him : i < m
  · exact ⟨⟨i,him⟩,rfl⟩
  · have he : i = m := by omega
    subst i
    refine ⟨⟨0,hm⟩,?_⟩
    simp [representative, AddCircle.coe_period, (Nat.cast_ne_zero.mpr hm.ne' : (m : ℝ) ≠ 0)]

/-- If unwrapped representatives have different labels, a grid endpoint lies
between them, and hence within their real distance of the first point. -/
theorem different_labels_real_boundary (m : ℕ) (hm : 0 < m) (u v : AddCircle δ)
    (hne : quantize δ m hm u ≠ quantize δ m hm v) :
    ∃ j : Fin m, dist u (representative δ m j) ≤ |phase δ u-phase δ v| := by
  have hδ : 0 < δ := Fact.out
  have hmr : (0 : ℝ) < m := Nat.cast_pos.mpr hm
  have hu := phase_error δ m hm u
  have hv := phase_error δ m hm v
  have hne' : (quantize δ m hm u).val ≠ (quantize δ m hm v).val :=
    fun h => hne (Fin.ext h)
  rcases lt_or_gt_of_ne hne' with hlt | hgt
  · let i := (quantize δ m hm u).val+1
    have him : i ≤ m := by dsimp [i]; omega
    obtain ⟨j,hj⟩ := exists_endpoint δ m hm i him
    have hib : (i : ℝ) ≤ (quantize δ m hm v).val := by exact_mod_cast (Nat.succ_le_of_lt hlt)
    have hlo : phase δ u ≤ δ*i/m := by
      dsimp [i]
      push_cast
      simp only [mul_add,add_div,mul_one]
      linarith [hu.2]
    have hhi : δ*i/m ≤ phase δ v := by
      have hmul : δ*i/m ≤ δ*(quantize δ m hm v).val/m :=
        div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hib hδ.le) hmr.le
      linarith [hv.1]
    refine ⟨j,?_⟩
    rw [hj]
    have h := dist_to_real_le δ u (δ*i/m)
    rw [abs_of_nonpos (by linarith : phase δ u-δ*i/m ≤ 0)] at h
    rw [abs_of_nonpos (by linarith : phase δ u-phase δ v ≤ 0)]
    linarith
  · let i := (quantize δ m hm u).val
    obtain ⟨j,hj⟩ := exists_endpoint δ m hm i (Nat.le_of_lt (quantize δ m hm u).isLt)
    have hib : (quantize δ m hm v).val+1 ≤ i := Nat.succ_le_of_lt hgt
    have hibr : ((quantize δ m hm v).val : ℝ)+1 ≤ i := by exact_mod_cast hib
    have hmul : δ*((quantize δ m hm v).val+1)/m ≤ δ*i/m :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hibr hδ.le) hmr.le
    have hhi : δ*i/m ≤ phase δ u := by exact sub_nonneg.mp hu.1
    have hlo : phase δ v ≤ δ*i/m := by
      have he : δ*((quantize δ m hm v).val+1)/m = δ*(quantize δ m hm v).val/m+δ/m := by ring
      rw [he] at hmul
      linarith [hv.2]
    refine ⟨j,?_⟩
    rw [hj]
    have h := dist_to_real_le δ u (δ*i/m)
    rw [abs_of_nonneg (by linarith : 0 ≤ phase δ u-δ*i/m)] at h
    rw [abs_of_nonneg (by linarith : 0 ≤ phase δ u-phase δ v)]
    linarith

/-- The actual circle distance handles all lifts; a nonzero lift crosses the seam. -/
theorem different_labels_near_boundary (m : ℕ) (hm : 0 < m) (u v : AddCircle δ)
    (r : ℝ) (hdist : dist u v ≤ r)
    (hne : quantize δ m hm u ≠ quantize δ m hm v) :
    ∃ j : Fin m, dist u (representative δ m j) ≤ r := by
  have hδ : 0 < δ := Fact.out
  have hu := phase_mem δ u
  have hv := phase_mem δ v
  have hmem : phase δ v ∈ ((↑) : ℝ → AddCircle δ) ⁻¹'
      _root_.Metric.closedBall ((phase δ u : ℝ) : AddCircle δ) r := by
    simpa only [Set.mem_preimage,_root_.Metric.mem_closedBall,coe_phase,dist_comm] using hdist
  rw [AddCircle.coe_real_preimage_closedBall_eq_iUnion] at hmem
  obtain ⟨z,hz⟩ := Set.mem_iUnion.mp hmem
  have hz' : |phase δ v-(phase δ u+(z : ℝ)*δ)| ≤ r := by
    simpa only [_root_.Metric.mem_closedBall,Real.dist_eq,zsmul_eq_mul] using hz
  rcases lt_trichotomy z 0 with hzneg | hz0 | hzpos
  · have hzr : (z : ℝ) ≤ -1 := by exact_mod_cast (show z ≤ -1 by omega)
    have hmul : (z : ℝ)*δ ≤ -δ := by nlinarith
    obtain ⟨j,hj⟩ := exists_endpoint δ m hm m le_rfl
    refine ⟨j,?_⟩
    have hmr : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hm.ne'
    have hj' : representative δ m j = ((δ : ℝ) : AddCircle δ) := by simpa [hmr] using hj
    rw [hj']
    have h := dist_to_real_le δ u δ
    rw [abs_of_nonpos (by linarith [hu.2] : phase δ u-δ ≤ 0)] at h
    have hupper := (le_abs_self (phase δ v-(phase δ u+(z : ℝ)*δ))).trans hz'
    linarith [hv.1]
  · subst z
    simp only [Int.cast_zero,zero_mul,add_zero] at hz'
    obtain ⟨j,hj⟩ := different_labels_real_boundary δ m hm u v hne
    exact ⟨j,hj.trans (by simpa only [abs_sub_comm] using hz')⟩
  · have hzr : (1 : ℝ) ≤ z := by exact_mod_cast (show 1 ≤ z by omega)
    have hmul : δ ≤ (z : ℝ)*δ := by nlinarith
    obtain ⟨j,hj⟩ := exists_endpoint δ m hm 0 (Nat.zero_le _)
    refine ⟨j,?_⟩
    simp only [Nat.cast_zero,mul_zero,zero_div] at hj
    rw [hj]
    have h := dist_to_real_le δ u 0
    rw [sub_zero,abs_of_nonneg hu.1] at h
    have hupper := (neg_le_abs (phase δ v-(phase δ u+(z : ℝ)*δ))).trans hz'
    linarith [hv.2]

/-- Actual endpoints of the m-cell half-open circle grid. -/
def endpoints (m : ℕ) : Finset (AddCircle δ) := by
  classical
  exact Finset.univ.image (representative δ m)

theorem endpoints_card_le (m : ℕ) : (endpoints δ m).card ≤ m := by
  classical
  simpa only [endpoints,Finset.card_univ,Fintype.card_fin] using
    Finset.card_image_le (f := representative δ m) (s := Finset.univ)

/-- Quantizing initial phase and the cumulative shift has a uniform error
probability. The bound is independent of the shift, and hence of time. -/
theorem quantized_sum_disagreement_le (m : ℕ) (hm : 0 < m) (Q : ℕ) (hQ : 0 < Q)
    (v : AddCircle δ) :
    (RotationSkewProduct.circleProbability δ {u |
      quantize δ m hm (u+v) ≠ quantize δ m hm
        (representative δ Q (quantize δ Q hQ u) +
          representative δ Q (quantize δ Q hQ v))}).toReal ≤ 4*(m : ℝ)/Q := by
  classical
  letI := RotationSkewProduct.circleProbability_isProbability δ
  let μ := RotationSkewProduct.circleProbability δ
  let E := ⋃ b ∈ endpoints δ m, _root_.Metric.closedBall b (2*δ/Q)
  have hsub : {u | quantize δ m hm (u+v) ≠ quantize δ m hm
      (representative δ Q (quantize δ Q hQ u) + representative δ Q (quantize δ Q hQ v))} ⊆
      (fun u => v+u) ⁻¹' E := by
    intro u hu
    obtain ⟨j,hj⟩ := different_labels_near_boundary δ m hm (u+v)
      (representative δ Q (quantize δ Q hQ u) + representative δ Q (quantize δ Q hQ v))
      (2*δ/Q) (dist_add_quantize δ Q hQ u v) hu
    have hb : representative δ m j ∈ endpoints δ m :=
      Finset.mem_image.mpr ⟨j,Finset.mem_univ _,rfl⟩
    exact Set.mem_iUnion.mpr ⟨representative δ m j,
      Set.mem_iUnion.mpr ⟨hb,by simpa only [add_comm,_root_.Metric.mem_closedBall] using hj⟩⟩
  have hμ : μ {u | quantize δ m hm (u+v) ≠ quantize δ m hm
      (representative δ Q (quantize δ Q hQ u) + representative δ Q (quantize δ Q hQ v))} ≤ μ E := by
    exact (measure_mono hsub).trans_eq (measure_preimage_add μ v E)
  have hδ : 0 < δ := Fact.out
  have hQr : (0 : ℝ) < Q := Nat.cast_pos.mpr hQ
  have hmass := probability_boundary_le δ (endpoints δ m) (2*δ/Q) (by positivity)
  have hcard : ((endpoints δ m).card : ℝ) ≤ m := Nat.cast_le.mpr (endpoints_card_le δ m)
  calc
    _ ≤ (μ E).toReal := ENNReal.toReal_mono (measure_ne_top μ E) hμ
    _ ≤ (endpoints δ m).card * (2*(2*δ/Q)/δ) := hmass
    _ ≤ (m : ℝ)*(2*(2*δ/Q)/δ) := mul_le_mul_of_nonneg_right hcard (by positivity)
    _ = 4*(m : ℝ)/Q := by field_simp; ring

end Foundations.Entropy.CircleGrid

