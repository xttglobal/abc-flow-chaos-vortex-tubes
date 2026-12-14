/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideWindow

/-! The retained oblique-section branch is the first positive crossing for
 every source on the original historical shooting interval. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit

def hit (a : ℝ) : ℝ := by
  classical
  exact if ha : a ∈ domain then (common_crossing a ha).choose else 0

theorem hit_spec (a : ℝ) (ha : a ∈ domain) :
    hit a ∈ timeWindow ∧ event (coverFlow (hit a) (physicalStart a))=level := by
  classical
  rw [hit,dif_pos ha]
  exact (common_crossing a ha).choose_spec.1

theorem hit_unique (a : ℝ) (ha : a ∈ domain) (t : ℝ)
    (ht : t ∈ timeWindow) (he : event (coverFlow t (physicalStart a))=level) : t=hit a := by
  have h := (common_crossing a ha).choose_spec.2
  exact (h t ⟨ht,he⟩).trans (h (hit a) (hit_spec a ha)).symm

theorem hit_continuousOn : ContinuousOn hit domain := by
  letI : CompactSpace timeWindow := by unfold timeWindow; infer_instance
  let τ : domain → timeWindow := fun a => ⟨hit a,(hit_spec a a.property).1⟩
  have hτ : Continuous τ := by
    apply continuous_of_unique_compact_root
      (fun p : domain × timeWindow => event (coverFlow p.2 (physicalStart p.1)))
      (event.continuous.comp (coverFlow.cont'.comp
        ((continuous_subtype_val.comp continuous_snd).prodMk
          (physicalStart_continuous.comp (continuous_subtype_val.comp continuous_fst)))))
      level τ (fun a => (hit_spec a a.property).2)
    intro a t ht
    exact Subtype.ext (hit_unique a a.property t t.property ht)
  rw [continuousOn_iff_continuous_restrict]
  exact continuous_subtype_val.comp hτ

theorem whole_speed (a : ℝ) (ha : a ∈ domain) (t : ℝ)
    (ht : t ∈ Icc 0 ((centerTime : ℝ)+delta)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t (physicalStart a))) := by
  by_cases hc : t ≤ (centerTime : ℝ)
  · exact trace_speed a ha t ⟨ht.1,hc⟩
  · have hw : t ∈ timeWindow := ⟨by
      have hd : (0 : ℝ) ≤ delta := by norm_num [delta]
      linarith,ht.2⟩
    have hg : speedLower ≤ speedBox.lo := by decide +kernel
    exact (Rat.cast_le.mpr hg).trans (speed_mem a ha t (window_abs hw)).1

theorem hit_pos (a : ℝ) (ha : a ∈ domain) : 0 < hit a :=
  (by norm_num [centerTime,delta] : (0 : ℝ)<(centerTime : ℝ)-delta).trans_le
    (hit_spec a ha).1.1

theorem first_crossing (a : ℝ) (ha : a ∈ domain) :
    IsLeast {t : ℝ | 0<t ∧ event (coverFlow t (physicalStart a))=level} (hit a) := by
  refine ⟨⟨hit_pos a ha,(hit_spec a ha).2⟩,?_⟩
  intro t ht
  by_contra h
  have hlt : t < hit a := lt_of_not_ge h
  have hend := (hit_spec a ha).1.2
  have hi := coverFlow_functional_increase (physicalStart a) event
    (whole_speed a ha) (show t ∈ Icc 0 ((centerTime : ℝ)+delta) from
      ⟨ht.1.le,hlt.le.trans hend⟩)
    (show hit a ∈ Icc 0 ((centerTime : ℝ)+delta) from ⟨(hit_pos a ha).le,hend⟩) hlt.le
  rw [ht.2,(hit_spec a ha).2,sub_self] at hi
  have hs : (0 : ℝ)<speedLower := Rat.cast_pos.mpr speedLower_pos
  nlinarith

theorem shooting_strictMonoOn : StrictMonoOn (residual hit) domain := by
  apply residual_strictMonoOn hit hit_continuousOn
  · intro a ha
    exact (hit_spec a ha).2
  · intro a ha
    exact ((Rat.cast_pos.mpr speed_pos).trans_le
      (speed_mem a ha (hit a) (window_abs (hit_spec a ha).1)).1).ne'
  · intro a ha
    exact shootingSlope_pos a (Ioo_subset_Icc_self ha) (hit a)
      (hit_spec a (Ioo_subset_Icc_self ha)).1

theorem zero_unique {a b : ℝ} (ha : a ∈ domain) (hb : b ∈ domain)
    (hza : residual hit a=0) (hzb : residual hit b=0) : a=b :=
  shooting_strictMonoOn.injOn ha hb (hza.trans hzb.symm)

end ABCFlow.HyperbolicWide
