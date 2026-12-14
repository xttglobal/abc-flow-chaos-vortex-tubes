/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PeriodicReturnCounting
import ABCFlow.ShiftEntropy

/-! The exact log-Perron lower bound for the paper's full section map.
Separated marked periodic points supply finite dynamical nets; their renewal
counts grow as root^n up to a fixed multiplicative constant. This proof does
not infer entropy merely from unseparated periodic-orbit growth. -/
set_option autoImplicit false
namespace ABCFlow.FullSectionEntropy
open Set Dynamics ExpGrowth Filter Fin.NatCast
open scoped Uniformity NNReal ENNReal
open PeriodicWordCounting RenewalLoopWords EntropyConstants
abbrev K := FullSectionFactor.invariantSet certifiedLegData
noncomputable abbrev P := FullSectionFactor.returnMap certifiedLegData
local instance : CompactSpace K :=
  isCompact_iff_compactSpace.mp (FullSectionFactor.invariantSet_compact certifiedLegData)
local instance : UniformSpace (Fin 8) := uniformSpaceOfCompactR1

noncomputable def vertex (x : K) : Fin 8 := (FullSectionFactor.code certifiedLegData x).val 0

theorem vertex_continuous : Continuous vertex :=
  (continuous_apply 0).comp (continuous_subtype_val.comp
    (FullSectionFactor.code_continuous certifiedLegData))

theorem vertex_mem (x : K) : (x : Torus) ∈ (Geometry.rectangles (vertex x)).carrier := by
  have h := FullSectionFactor.point_mem
    (((FullSectionFactor.evaluateHomeomorph certifiedLegData).symm x).val 0)
  have he : FullSectionFactor.point
      (((FullSectionFactor.evaluateHomeomorph certifiedLegData).symm x).val 0) = x :=
    congrArg Subtype.val ((FullSectionFactor.evaluateHomeomorph certifiedLegData).apply_symm_apply x)
  rwa [he] at h

theorem vertex_fullPoint {n : ℕ} [NeZero n] {w : Word n}
    (r : Realization w) (j : Fin n) : vertex (r.fullPoint j) = Geometry.source (w.val j) := by
  by_contra h
  exact Set.disjoint_left.mp (rectangles_pairwise_disjoint h) (vertex_mem (r.fullPoint j)) (r.mem j)

def symbolEntourage : Set (K × K) := {p | vertex p.1 = vertex p.2}

theorem symbolEntourage_mem : symbolEntourage ∈ 𝓤 K :=
  (CompactSpace.uniformContinuous_of_continuous vertex_continuous)
    (DiscreteUniformity.relId_mem_uniformity (Fin 8))

noncomputable def wordNet (n : ℕ) [NeZero n] : Finset K := by
  classical
  exact (ExponentialStreamlines.words n).image PeriodicReturnCounting.mark

theorem wordNet_card (n : ℕ) [NeZero n] : (wordNet n).card = (walks n).card := by
  classical
  rw [wordNet, Finset.card_image_of_injective _ PeriodicReturnCounting.mark_injective,
    ExponentialStreamlines.card_words]

theorem wordNet_isDynNetIn (n : ℕ) [NeZero n] :
    IsDynNetIn P univ symbolEntourage n (wordNet n) := by
  classical
  refine ⟨subset_univ _, ?_⟩
  intro x hx y hy hxy
  obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hx
  obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hy
  simp only [Function.onFun]
  rw [Set.disjoint_left]
  intro z hzw hzv
  have hs (j : Fin n) : Geometry.source (w.val j) = Geometry.source (v.val j) := by
    have ha := (mem_ball_dynEntourage.mp hzw) j.val j.isLt
    have hb := (mem_ball_dynEntourage.mp hzv) j.val j.isLt
    change vertex (P^[j.val] (PeriodicReturnCounting.mark w)) = vertex (P^[j.val] z) at ha
    change vertex (P^[j.val] (PeriodicReturnCounting.mark v)) = vertex (P^[j.val] z) at hb
    have he := ha.trans hb.symm
    simpa only [PeriodicReturnCounting.mark, P, Realization.iterate_return_fullPoint,
      zero_add, Fin.cast_val_eq_self, vertex_fullPoint] using he
  have he : w = v := by
    apply Subtype.ext
    funext j
    apply ChartSymbolicSystem.edge_determined _ _ (hs j)
    rw [w.property, v.property, hs]
  exact hxy (congrArg PeriodicReturnCounting.mark he)

theorem word_count_le (n : ℕ) [NeZero n] :
    ((walks n).card : ℕ∞) ≤ netMaxcard P univ symbolEntourage n := by
  simpa only [wordNet_card] using (wordNet_isDynNetIn n).card_le_netMaxcard

/-- The exact log-root lower bound for the standard cover entropy of the
actual full-section return homeomorphism. -/
theorem entropy_ge_log_root : (Real.log root : EReal) ≤ coverEntropy P univ := by
  have hr : 0 < root := lt_trans (by norm_num) root_gt_one
  let a : ℝ≥0∞ := ENNReal.ofReal root
  let u : ℕ → ℝ≥0∞ := fun n => (netMaxcard P univ symbolEntourage n).toENNReal
  have hdom : ∀ᶠ n in atTop, a ^ n ≤ a ^ 7 * u n := by
    filter_upwards [eventually_ge_atTop 1] with n hn
    letI : NeZero n := ⟨by omega⟩
    have h := ENNReal.ofReal_le_ofReal (card_walks_lower n)
    have hc : a ^ n ≤ (walks n).card * a ^ 7 := by
      simpa only [a, ENNReal.ofReal_pow hr.le, ENNReal.ofReal_mul (Nat.cast_nonneg _),
        ENNReal.ofReal_natCast] using h
    have hnet : ((walks n).card : ℝ≥0∞) ≤ u n := by
      simpa [u] using ENat.toENNReal_mono (word_count_le n)
    calc
      a ^ n ≤ (walks n).card * a ^ 7 := hc
      _ ≤ u n * a ^ 7 := mul_le_mul_of_nonneg_right hnet (by positivity)
      _ = a ^ 7 * u n := mul_comm _ _
  have hg : ENNReal.log a ≤ netEntropyEntourage P univ symbolEntourage := by
    calc
      ENNReal.log a = expGrowthSup (fun n => a ^ n) := expGrowthSup_pow.symm
      _ ≤ expGrowthSup u := expGrowthSup_le_of_eventually_le (by finiteness) hdom
      _ = netEntropyEntourage P univ symbolEntourage := rfl
  have hl : ENNReal.log a = (Real.log root : EReal) := ENNReal.log_ofReal_of_pos hr
  rw [hl] at hg
  exact hg.trans (netEntropyEntourage_le_coverEntropy P univ symbolEntourage_mem)

end ABCFlow.FullSectionEntropy
