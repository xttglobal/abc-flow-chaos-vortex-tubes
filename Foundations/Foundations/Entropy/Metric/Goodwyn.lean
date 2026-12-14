/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.GoodwynFiniteBlock
import Foundations.Entropy.Metric.CompactMinimumOrbitCover
import Foundations.Entropy.Metric.Supremum

/-! Goodwyn comparison for continuous probability-preserving endomorphisms of
compact metric spaces. Both entropy definitions are the existing full ones. -/
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MetricSpace X] [CompactSpace X]
variable [MeasurableSpace X] [BorelSpace X]
variable [Fintype J] [Nonempty J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- Every finite observable rate is bounded by the original Bowen cover entropy. -/
theorem partitionEntropyRate_le_coverEntropy (μ : Measure X) [IsProbabilityMeasure μ]
    (T : X → X) (hTc : Continuous T) (hT : MeasurePreserving T μ μ)
    (ξ : X → J) (hξ : Measurable ξ) :
    (partitionEntropyRate T μ ξ hT.measurable hξ : EReal) ≤ Dynamics.coverEntropy T univ := by
  letI : Nonempty X := nonempty_of_isProbabilityMeasure μ
  let h : ℝ := partitionEntropyRate T μ ξ hT.measurable hξ
  have heps : ∀ ε : ℝ, 0 < ε → ((h-ε : ℝ) : EReal) ≤ Dynamics.coverEntropy T univ := by
    intro ε hε
    obtain ⟨ρ,hρ,hblock⟩ := exists_scale_nameEntropy_le_cover μ T hTc hT ξ hξ ε hε
    let U : Set (X × X) := {p | dist p.1 p.2 < ρ}
    have hgrowth : ∀ᶠ n : ℕ in atTop,
        EReal.exp (((h-ε : ℝ) : EReal) * n) ≤
          (Dynamics.coverMincard T univ U n : ℝ≥0∞) := by
      filter_upwards [eventually_ge_atTop 1] with n hn
      obtain ⟨q,c,hcard,hcover⟩ := exists_compact_minimum_orbit_cover T hTc ρ hρ n
      have hb := hblock n q c hcover
      have hrate := partitionEntropyRate_le_quotient T μ ξ hT.measurable hξ n hn
      have hnpos : (0 : ℝ) < n := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hn)
      have hmul : h * n ≤ nameEntropy T μ ξ hT.measurable hξ n :=
        (le_div_iff₀ hnpos).mp hrate
      have hlog : (h-ε) * n ≤ Real.log (q+1 : ℕ) := by nlinarith
      have hexp : Real.exp ((h-ε)*n) ≤ (q+1 : ℕ) := by
        exact (Real.exp_le_exp.mpr hlog).trans_eq (Real.exp_log (by positivity))
      rw [← hcard]
      rw [← EReal.coe_natCast, ← EReal.coe_mul, EReal.exp_coe]
      have hc : ((q+1 : ℕ) : ℝ≥0∞) = (((q+1 : ℕ) : ℕ∞) : ℝ≥0∞) := by norm_cast
      rw [← hc, ← ENNReal.ofReal_natCast]
      exact ENNReal.ofReal_le_ofReal hexp
    have hfirst := Eventually.le_expGrowthInf hgrowth
    have hsecond := hfirst.trans (ExpGrowth.expGrowthInf_le_expGrowthSup)
    exact hsecond.trans (Dynamics.coverEntropyEntourage_le_coverEntropy T univ
      (_root_.Metric.dist_mem_uniformity hρ))
  by_contra hn
  obtain ⟨a,ha,har⟩ := EReal.exists_between_coe_real (lt_of_not_ge hn)
  have har' : a < h := EReal.coe_lt_coe_iff.mp har
  have hb := heps (h-a) (sub_pos.mpr har')
  have he : h-(h-a) = a := by ring
  rw [he] at hb
  exact (not_lt_of_ge hb) ha

/-- Full metric entropy is at most topological cover entropy. Infinite entropy,
nonergodic probabilities and noninvertible maps are included. -/
theorem metricEntropy_le_coverEntropy (μ : Measure X) [IsProbabilityMeasure μ]
    (T : X → X) (hTc : Continuous T) (hT : MeasurePreserving T μ μ) :
    (metricEntropy T μ hTc.measurable : EReal) ≤ Dynamics.coverEntropy T univ := by
  letI : Nonempty X := nonempty_of_isProbabilityMeasure μ
  have hbound : metricEntropy T μ hTc.measurable ≤ (Dynamics.coverEntropy T univ).toENNReal := by
    apply metricEntropy_le
    intro k ξ hξ
    exact EReal.toENNReal_le_toENNReal (partitionEntropyRate_le_coverEntropy μ T hTc hT ξ hξ)
  have htop : 0 ≤ Dynamics.coverEntropy T univ := Dynamics.coverEntropy_nonneg T Set.univ_nonempty
  exact (EReal.coe_ennreal_le_coe_ennreal_iff.mpr hbound).trans_eq (EReal.coe_toENNReal htop)

end Foundations.Entropy.Metric
