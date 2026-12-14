/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SpatialTaylor
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.Analytic.ChangeOrigin
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.Normed.Module.Multilinear.Curry
import Mathlib.Analysis.Normed.Operator.Prod

/-! A joint time/space power series for the positive-time-coefficient sum.
The product space carries its usual maximum norm. Absolute summability
justifies regrouping the actual spatial Taylor expansions by total degree.
-/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.JointTaylor

open Filter
open scoped Topology NNReal ENNReal ContDiff

abbrev Domain := ℝ × Space

def spatial (x : Space) (i : Fin 3) (n m : ℕ) : Space [×m]→L[ℝ] ℝ :=
  SpatialTaylor.series (fun y => TimeTaylor.coefficient (n + 1) y i) x m

theorem spatial_norm_le (x : Space) (i : Fin 3) (n m : ℕ) :
    ‖spatial x i n m‖ ≤ 6 ^ (n + 1) := by
  have hfac := Real.pow_div_factorial_le_exp (n + 1 : ℝ) (by positivity : (0 : ℝ) ≤ n + 1) m
  have hexp : Real.exp (n + 1 : ℝ) ≤ 3 ^ (n + 1) := by
    have he := Real.exp_nat_mul 1 (n + 1)
    simp only [mul_one, Nat.cast_add, Nat.cast_one] at he
    rw [he]
    exact pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_three.le _
  calc
    _ ≤ (2 ^ (n + 1) / (n + 1)) * (n + 1 : ℝ) ^ m / m.factorial :=
      TimeTaylor.coefficient_spatial_series_norm n m i x
    _ = (2 ^ (n + 1) / (n + 1)) * ((n + 1 : ℝ) ^ m / m.factorial) := by ring
    _ ≤ (2 ^ (n + 1) / (n + 1)) * 3 ^ (n + 1) :=
      mul_le_mul_of_nonneg_left (hfac.trans hexp) (by positivity)
    _ ≤ 2 ^ (n + 1) * 3 ^ (n + 1) :=
      mul_le_mul_of_nonneg_right (div_le_self (by positivity)
        (by linarith [Nat.cast_nonneg (α := ℝ) n])) (by positivity)
    _ = _ := by rw [← mul_pow]; norm_num

def timePower (n : ℕ) : Domain [×n]→L[ℝ] ℝ :=
  (ContinuousMultilinearMap.mkPiAlgebra ℝ (Fin n) ℝ).compContinuousLinearMap
    (fun _ => ContinuousLinearMap.fst ℝ ℝ Space)

def spatialLift (x : Space) (i : Fin 3) (n m : ℕ) : Domain [×m]→L[ℝ] ℝ :=
  (spatial x i n m).compContinuousLinearMap (fun _ => ContinuousLinearMap.snd ℝ ℝ Space)

def block (x : Space) (i : Fin 3) (n m : ℕ) : Domain [×(n + m)]→L[ℝ] ℝ :=
  ContinuousMultilinearMap.domDomCongr (finSumFinEquiv)
    ((ContinuousMultilinearMap.currySumEquiv ℝ (Fin n) (Fin m) Domain ℝ).symm
      ((timePower n).smulRight (spatialLift x i n m)))

theorem block_apply (x : Space) (i : Fin 3) (n m : ℕ) (z : Domain) :
    block x i n m (fun _ => z) = z.1 ^ n * spatial x i n m (fun _ => z.2) := by
  change ((timePower n).smulRight (spatialLift x i n m)).uncurrySum (fun _ => z) = _
  simp [ContinuousMultilinearMap.uncurrySum_apply, timePower, spatialLift,
    smul_eq_mul]

theorem timePower_norm_le (n : ℕ) : ‖timePower n‖ ≤ 1 := by
  have h := ContinuousMultilinearMap.norm_compContinuousLinearMap_le
    (ContinuousMultilinearMap.mkPiAlgebra ℝ (Fin n) ℝ)
    (fun _ => ContinuousLinearMap.fst ℝ ℝ Space)
  simpa [timePower] using h

theorem spatialLift_norm_le (x : Space) (i : Fin 3) (n m : ℕ) :
    ‖spatialLift x i n m‖ ≤ ‖spatial x i n m‖ := by
  calc
    _ ≤ ‖spatial x i n m‖ * ∏ _ : Fin m, ‖ContinuousLinearMap.snd ℝ ℝ Space‖ :=
      ContinuousMultilinearMap.norm_compContinuousLinearMap_le _ _
    _ ≤ ‖spatial x i n m‖ * ∏ _ : Fin m, (1 : ℝ) := by
      apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
      exact Finset.prod_le_prod (fun _ _ => norm_nonneg _) (fun _ _ =>
        ContinuousLinearMap.norm_snd_le ℝ ℝ Space)
    _ = _ := by simp

theorem block_norm_le (x : Space) (i : Fin 3) (n m : ℕ) :
    ‖block x i n m‖ ≤ 6 ^ (n + 1) := by
  rw [block, ContinuousMultilinearMap.norm_domDomCongr,
    LinearIsometryEquiv.norm_map, ContinuousMultilinearMap.norm_smulRight]
  calc
    _ ≤ 1 * ‖spatialLift x i n m‖ :=
      mul_le_mul_of_nonneg_right (timePower_norm_le n) (norm_nonneg _)
    _ ≤ 6 ^ (n + 1) := by
      simpa using (spatialLift_norm_le x i n m).trans (spatial_norm_le x i n m)

def totalBlock (x : Space) (i : Fin 3) (k : ℕ) (p : ↥(Finset.antidiagonal k)) :
    Domain [×k]→L[ℝ] ℝ :=
  ContinuousMultilinearMap.domDomCongr (finCongr (Finset.mem_antidiagonal.mp p.property))
    (block x i p.val.1 p.val.2)

def series (x : Space) (i : Fin 3) : FormalMultilinearSeries ℝ Domain ℝ :=
  fun k => ∑ p : ↥(Finset.antidiagonal k), totalBlock x i k p

theorem series_apply (x : Space) (i : Fin 3) (k : ℕ) (z : Domain) :
    series x i k (fun _ => z) = ∑ p : ↥(Finset.antidiagonal k),
      z.1 ^ p.val.1 * spatial x i p.val.1 p.val.2 (fun _ => z.2) := by
  simp [series, totalBlock, ContinuousMultilinearMap.domDomCongr_apply, block_apply]

theorem series_norm_le (x : Space) (i : Fin 3) (k : ℕ) :
    ‖series x i k‖ ≤ (k + 1 : ℝ) * 6 ^ (k + 1) := by
  calc
    _ ≤ ∑ p : ↥(Finset.antidiagonal k), ‖totalBlock x i k p‖ := norm_sum_le _ _
    _ ≤ ∑ _p : ↥(Finset.antidiagonal k), (6 : ℝ) ^ (k + 1) := by
      apply Finset.sum_le_sum
      intro p _
      have hp := Finset.mem_antidiagonal.mp p.property
      rw [totalBlock, ContinuousMultilinearMap.norm_domDomCongr]
      exact (block_norm_le x i p.val.1 p.val.2).trans
        (pow_le_pow_right₀ (by norm_num) (by omega))
    _ = _ := by simp

theorem series_radius (x : Space) (i : Fin 3) :
    (1 / 8 : ℝ≥0∞) ≤ (series x i).radius := by
  have hs : Summable (fun k : ℕ => (k + 1 : ℝ) * (3 / 4 : ℝ) ^ k) := by
    have h1 := summable_pow_mul_geometric_of_norm_lt_one 1
      (by norm_num : ‖(3 / 4 : ℝ)‖ < 1)
    have h0 := summable_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 3 / 4)
      (by norm_num : (3 / 4 : ℝ) < 1)
    simpa [pow_one, add_mul] using h1.add h0
  have h : Summable (fun k => ‖series x i k‖ * (1 / 8 : ℝ) ^ k) := by
    apply (hs.mul_left 6).of_nonneg_of_le (fun k => by positivity)
    intro k
    calc
      _ ≤ ((k + 1 : ℝ) * 6 ^ (k + 1)) * (1 / 8 : ℝ) ^ k :=
        mul_le_mul_of_nonneg_right (series_norm_le x i k) (by positivity)
      _ = _ := by
        rw [show (3 / 4 : ℝ) = 6 * (1 / 8) by norm_num, mul_pow, pow_succ]
        ring
  simpa using (series x i).le_radius_of_summable_norm (r := (1 / 8 : ℝ≥0)) h

def term (x : Space) (i : Fin 3) (z : Domain) (p : ℕ × ℕ) : ℝ :=
  z.1 ^ p.1 * spatial x i p.1 p.2 (fun _ => z.2)

theorem term_summable (x : Space) (i : Fin 3) {z : Domain} (hz : ‖z‖ ≤ 1 / 8) :
    Summable (term x i z) := by
  have h1 : Summable (fun n : ℕ => ‖(6 : ℝ) * (3 / 4 : ℝ) ^ n‖) := by
    simpa [norm_mul, norm_pow] using
      (summable_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 3 / 4)
        (by norm_num : (3 / 4 : ℝ) < 1)).mul_left 6
  have h2 : Summable (fun m : ℕ => ‖(1 / 8 : ℝ) ^ m‖) := by
    simpa [norm_pow] using summable_geometric_of_lt_one
      (by norm_num : (0 : ℝ) ≤ 1 / 8) (by norm_num : (1 / 8 : ℝ) < 1)
  apply (summable_mul_of_summable_norm h1 h2).of_norm_bounded
  intro p
  rw [show term x i z p = block x i p.1 p.2 (fun _ => z) from
    (block_apply x i p.1 p.2 z).symm]
  calc
    _ ≤ ‖block x i p.1 p.2‖ * ‖z‖ ^ (p.1 + p.2) := by
      simpa using (block x i p.1 p.2).le_opNorm (fun _ => z)
    _ ≤ 6 ^ (p.1 + 1) * (1 / 8 : ℝ) ^ (p.1 + p.2) :=
      mul_le_mul (block_norm_le x i p.1 p.2)
        (pow_le_pow_left₀ (norm_nonneg _) hz _) (by positivity) (by positivity)
    _ = _ := by
      rw [show (3 / 4 : ℝ) = 6 * (1 / 8) by norm_num, mul_pow, pow_succ, pow_add]
      ring

def average (i : Fin 3) (z : Domain) : ℝ :=
  ∑' n, z.1 ^ n * TimeTaylor.coefficient (n + 1) z.2 i

theorem series_hasSum (x : Space) (i : Fin 3) {z : Domain} (hz : ‖z‖ ≤ 1 / 8) :
    HasSum (fun k => series x i k (fun _ => z)) (average i ((0, x) + z)) := by
  have hs := term_summable x i hz
  have hsp (n : ℕ) : HasSum (fun m => term x i z (n, m))
      (z.1 ^ n * TimeTaylor.coefficient (n + 1) (x + z.2) i) :=
    (TimeTaylor.coefficient_hasSum_spatial n i x z.2).mul_left (z.1 ^ n)
  have hval : ∑' p, term x i z p = average i ((0, x) + z) := by
    rw [hs.tsum_prod']
    · simp_rw [(hsp _).tsum_eq]
      simp [average]
    · exact fun n => (hsp n).summable
  have heq := (Finset.HasAntidiagonal.sigmaAntidiagonalEquivProd.hasSum_iff).2 hs.hasSum
  have hgroup := heq.sigma (fun k => hasSum_fintype
    (fun p : ↥(Finset.antidiagonal k) => term x i z p.val))
  rw [hval] at hgroup
  convert hgroup using 1
  funext k
  exact series_apply x i k z

theorem average_hasFPowerSeries (x : Space) (i : Fin 3) :
    HasFPowerSeriesOnBall (average i) (series x i) (0, x) (1 / 8 : ℝ≥0∞) := by
  refine ⟨series_radius x i, by norm_num, ?_⟩
  intro z hz
  apply series_hasSum x i
  have h : ENNReal.ofReal ‖z‖ < ENNReal.ofReal (1 / 8) := by
    simpa [Metric.mem_eball, edist_dist, dist_zero_right] using hz
  exact ((ENNReal.ofReal_lt_ofReal_iff (by norm_num)).mp h).le

end ABCFlow.JointTaylor

