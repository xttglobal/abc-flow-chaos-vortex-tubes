/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RealComplexSeries
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Topology.Algebra.InfiniteSum.NatInt

/-! Complexification of a real analytic tail, without a symmetry assumption on
its multilinear coefficients. The zero finite head is imposed literally. -/
set_option autoImplicit false
noncomputable section
open scoped BigOperators Topology NNReal ENNReal
open Asymptotics

namespace ABCFlow.RealComplexMultilinear

def complexifyTail (N : ℕ) (p : FormalMultilinearSeries ℝ ℂ ℂ) :
    FormalMultilinearSeries ℂ (ℂ × ℂ) ℂ :=
  fun n => if n < N then 0 else complexifyCoefficient (p n)

theorem complexifyTail_norm_le (N : ℕ) (p : FormalMultilinearSeries ℝ ℂ ℂ) (n : ℕ) :
    ‖complexifyTail N p n‖ ≤ (2 : ℝ)^n*‖p n‖ := by
  by_cases hn : n < N
  · simp only [complexifyTail, if_pos hn, norm_zero]
    positivity
  · simpa only [complexifyTail, if_neg hn] using complexifyCoefficient_norm_le (p n)

theorem complexifyTail_radius_lower (N : ℕ) (p : FormalMultilinearSeries ℝ ℂ ℂ)
    {r : ℝ≥0} (hr : (r : ℝ≥0∞) < p.radius) :
    ((r/2 : ℝ≥0) : ℝ≥0∞) ≤ (complexifyTail N p).radius :=
  complex_radius_lower_of_coefficient_bound p (complexifyTail N p)
    (complexifyTail_norm_le N p) hr

theorem complexifyTail_radius_pos (N : ℕ) (p : FormalMultilinearSeries ℝ ℂ ℂ)
    (hp : 0 < p.radius) : 0 < (complexifyTail N p).radius :=
  complex_radius_pos_of_coefficient_bound p (complexifyTail N p)
    (complexifyTail_norm_le N p) hp

theorem complexifyTail_partialSum_zero (N : ℕ) (p : FormalMultilinearSeries ℝ ℂ ℂ)
    (Z : ℂ × ℂ) : (complexifyTail N p).partialSum N Z=0 := by
  unfold FormalMultilinearSeries.partialSum
  apply Finset.sum_eq_zero
  intro n hn
  simp [complexifyTail, Finset.mem_range.mp hn]

theorem complexifyTail_realSlice (N : ℕ) {p : FormalMultilinearSeries ℝ ℂ ℂ}
    {f : ℂ → ℂ} {r : ℝ≥0∞} (hp : HasFPowerSeriesOnBall f p 0 r)
    {w : ℂ} (hw : w ∈ Metric.eball 0 r) :
    (complexifyTail N p).sum (realSlice w)=f w-p.partialSum N w := by
  have hs : HasSum (fun n => p n (fun _ => w)) (f w) := by
    simpa only [zero_add] using hp.hasSum hw
  have hshift : HasSum (fun n => p (n+N) (fun _ => w))
      (f w-p.partialSum N w) := (hasSum_nat_add_iff' N).mpr hs
  have he (n : ℕ) :
      complexifyTail N p (n+N) (fun _ => realSlice w)=p (n+N) (fun _ => w) := by
    rw [complexifyTail, if_neg (Nat.not_lt.mpr (Nat.le_add_left N n))]
    exact complexifyCoefficient_realSlice (p (n+N)) (fun _ => w)
  have hqshift : HasSum (fun n => complexifyTail N p (n+N) (fun _ => realSlice w))
      (f w-p.partialSum N w) := by
    simpa only [he] using hshift
  have hz : (∑ n ∈ Finset.range N, complexifyTail N p n (fun _ => realSlice w))=0 :=
    complexifyTail_partialSum_zero N p (realSlice w)
  have hq : HasSum (fun n => complexifyTail N p n (fun _ => realSlice w))
      (f w-p.partialSum N w) := by
    apply (hasSum_nat_add_iff' N).mp
    simpa only [hz, sub_zero] using hqshift
  exact hq.tsum_eq

theorem complexifyTail_analyticOnNhd (N : ℕ) (p : FormalMultilinearSeries ℝ ℂ ℂ) :
    AnalyticOnNhd ℂ (complexifyTail N p).sum
      (Metric.eball 0 (complexifyTail N p).radius) :=
  (complexifyTail N p).analyticOnNhd

theorem complexifyTail_isBigO (N : ℕ) (p : FormalMultilinearSeries ℝ ℂ ℂ)
    (hp : 0 < p.radius) :
    (complexifyTail N p).sum =O[𝓝 0] (fun Z : ℂ × ℂ => ‖Z‖^N) := by
  have h := ((complexifyTail N p).hasFPowerSeriesOnBall
    (complexifyTail_radius_pos N p hp)).hasFPowerSeriesAt.isBigO_sub_partialSum_pow N
  simpa only [zero_add, complexifyTail_partialSum_zero, sub_zero] using h

theorem complexifyTail_bound (N : ℕ) (p : FormalMultilinearSeries ℝ ℂ ℂ)
    (hp : 0 < p.radius) :
    ∃ C>0, ∃ r>0, ∀ Z : ℂ × ℂ, ‖Z‖<r →
      ‖(complexifyTail N p).sum Z‖ ≤ C*‖Z‖^N := by
  obtain ⟨C,hC,hB⟩ := (complexifyTail_isBigO N p hp).exists_pos
  have hn : ∀ᶠ Z in 𝓝 (0 : ℂ × ℂ),
      ‖(complexifyTail N p).sum Z‖ ≤ C*‖Z‖^N := by
    simpa only [Real.norm_eq_abs, abs_pow, abs_norm] using hB.bound
  obtain ⟨r,hr,hball⟩ := Metric.mem_nhds_iff.mp hn
  refine ⟨C,hC,r,hr,?_⟩
  intro Z hZ
  exact hball (by simpa only [Metric.mem_ball, dist_zero_right] using hZ)

theorem complexifyTail_extension (N : ℕ) {p : FormalMultilinearSeries ℝ ℂ ℂ}
    {f : ℂ → ℂ} {r₀ : ℝ≥0∞} (hp : HasFPowerSeriesOnBall f p 0 r₀)
    (P : (ℂ × ℂ) → ℂ) (hP : AnalyticOnNhd ℂ P Set.univ)
    (htrace : ∀ w : ℂ, P (realSlice w)=p.partialSum N w) :
    ∃ F : (ℂ × ℂ) → ℂ, ∃ C>0, ∃ r>0,
      AnalyticOnNhd ℂ F (Metric.closedBall 0 r) ∧
      (∀ w : ℂ, ‖w‖≤r → F (realSlice w)=f w) ∧
      (∀ Z : ℂ × ℂ, ‖Z‖≤r → ‖F Z-P Z‖≤C*‖Z‖^N) := by
  let q := complexifyTail N p
  have hp0 : 0 < p.radius := hp.r_pos.trans_le hp.r_le
  have hq0 : 0 < q.radius := complexifyTail_radius_pos N p hp0
  obtain ⟨rTrace,hTrace,hTraceBall⟩ :=
    Metric.mem_nhds_iff.mp (Metric.eball_mem_nhds (0 : ℂ) hp.r_pos)
  obtain ⟨rAnalytic,hAnalytic,hqAnalytic⟩ :=
    (q.hasFPowerSeriesOnBall hq0).analyticAt.exists_ball_analyticOnNhd
  obtain ⟨C,hC,rBound,hBound,hqBound⟩ := complexifyTail_bound N p hp0
  let r := min rTrace (min rAnalytic rBound)/2
  have hmin : 0 < min rTrace (min rAnalytic rBound) :=
    lt_min hTrace (lt_min hAnalytic hBound)
  have hr : 0 < r := half_pos hmin
  have hrlt : r < min rTrace (min rAnalytic rBound) := half_lt_self hmin
  have hrTrace : r < rTrace := hrlt.trans_le (min_le_left _ _)
  have hrAnalytic : r < rAnalytic :=
    hrlt.trans_le ((min_le_right _ _).trans (min_le_left _ _))
  have hrBound : r < rBound :=
    hrlt.trans_le ((min_le_right _ _).trans (min_le_right _ _))
  let F : (ℂ × ℂ) → ℂ := fun Z => P Z+q.sum Z
  refine ⟨F,C,hC,r,hr,?_,?_,?_⟩
  · intro Z hZ
    have hn : ‖Z‖≤r := by simpa only [Metric.mem_closedBall, dist_zero_right] using hZ
    have hZball : Z ∈ Metric.ball 0 rAnalytic := by
      simpa only [Metric.mem_ball, dist_zero_right] using hn.trans_lt hrAnalytic
    exact (hP Z (Set.mem_univ Z)).add (hqAnalytic Z hZball)
  · intro w hw
    have hwball : w ∈ Metric.eball 0 r₀ := hTraceBall (by
      simpa only [Metric.mem_ball, dist_zero_right] using hw.trans_lt hrTrace)
    change P (realSlice w)+(complexifyTail N p).sum (realSlice w)=f w
    rw [htrace, complexifyTail_realSlice N hp hwball]
    ring
  · intro Z hZ
    have hb := hqBound Z (hZ.trans_lt hrBound)
    simpa only [F, add_sub_cancel_left] using hb

end ABCFlow.RealComplexMultilinear

