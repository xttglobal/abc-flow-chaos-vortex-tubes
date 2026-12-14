/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularFactors
import ABCFlow.AnnularChartGeometry

/-! The same normalized factors inherit real traces, holomorphy, and deck
periodicity. Physical trace membership uses the complex-plane radius. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open RealComplexMultilinear

theorem actual_factors_real_trace {K : ℂ → ℂ} {F G : (ℂ × ℂ) → ℂ}
    {z : ℂ} {r ρ θ y M : ℝ}
    (htrace : ∀ w : ℂ, ‖w‖ ≤ r → F (realSlice w)=K w ∧ G (realSlice w)=star (K w))
    (hρ : 0 ≤ ρ) (hy : |y| ≤ M) (hdom : ρ*M ≤ r) :
    plusFactor F z ρ (θ : ℂ) (y : ℂ)=
        K ((ρ : ℂ)*(y : ℂ)*polarPlus (θ : ℂ))/(z*((ρ : ℂ)*(y : ℂ)*polarPlus (θ : ℂ))) ∧
    minusFactor G z ρ (θ : ℂ) (y : ℂ)=
        star (K ((ρ : ℂ)*(y : ℂ)*polarPlus (θ : ℂ)))/
          (star z*((ρ : ℂ)*(y : ℂ)*polarMinus (θ : ℂ))) := by
  have hh := htrace _ (polar_real_input_bound θ hρ hy hdom)
  unfold plusFactor minusFactor
  rw [polarCartesian_real, hh.1, hh.2]
  exact ⟨rfl,rfl⟩

theorem actual_factors_real_conjugate {K : ℂ → ℂ} {F G : (ℂ × ℂ) → ℂ}
    {z : ℂ} {r ρ θ y M : ℝ}
    (htrace : ∀ w : ℂ, ‖w‖ ≤ r → F (realSlice w)=K w ∧ G (realSlice w)=star (K w))
    (hρ : 0 ≤ ρ) (hy : |y| ≤ M) (hdom : ρ*M ≤ r) :
    minusFactor G z ρ (θ : ℂ) (y : ℂ)=star (plusFactor F z ρ (θ : ℂ) (y : ℂ)) := by
  have hh := actual_factors_real_trace htrace hρ hy hdom (z := z) (θ := θ)
  rw [hh.1, hh.2]
  have hc := polar_denominator_conjugate z ρ θ y
  simp only [Complex.star_def, map_div₀] at hc ⊢
  rw [hc]

theorem actual_factors_analyticAt {F G : (ℂ × ℂ) → ℂ} {z : ℂ} {ρ r : ℝ}
    (p : ℂ × ℂ) (hF : AnalyticOnNhd ℂ F (Metric.closedBall 0 r))
    (hG : AnalyticOnNhd ℂ G (Metric.closedBall 0 r))
    (hdom : ‖polarCartesian ρ p.1 p.2‖ ≤ r)
    (hp : z*((ρ : ℂ)*p.2*polarPlus p.1) ≠ 0)
    (hn : star z*((ρ : ℂ)*p.2*polarMinus p.1) ≠ 0) :
    AnalyticAt ℂ (fun q : ℂ × ℂ => plusFactor F z ρ q.1 q.2) p ∧
      AnalyticAt ℂ (fun q : ℂ × ℂ => minusFactor G z ρ q.1 q.2) p := by
  have hmem : polarCartesian ρ p.1 p.2 ∈ Metric.closedBall 0 r := by
    simpa only [Metric.mem_closedBall, dist_zero_right] using hdom
  have hchart := polarCartesian_analyticAt ρ p
  have hplus : AnalyticAt ℂ (fun q : ℂ × ℂ => polarPlus q.1) p :=
    (analyticAt_fst.mul analyticAt_const).cexp'
  have hminus : AnalyticAt ℂ (fun q : ℂ × ℂ => polarMinus q.1) p :=
    (analyticAt_fst.mul analyticAt_const).neg.cexp'
  have hdp : AnalyticAt ℂ (fun q : ℂ × ℂ => z*((ρ : ℂ)*q.2*polarPlus q.1)) p :=
    analyticAt_const.mul ((analyticAt_const.mul analyticAt_snd).mul hplus)
  have hdn : AnalyticAt ℂ (fun q : ℂ × ℂ => star z*((ρ : ℂ)*q.2*polarMinus q.1)) p :=
    analyticAt_const.mul ((analyticAt_const.mul analyticAt_snd).mul hminus)
  exact ⟨((hF _ hmem).comp (f := fun q : ℂ × ℂ => polarCartesian ρ q.1 q.2) hchart).div hdp hp,
    ((hG _ hmem).comp (f := fun q : ℂ × ℂ => polarCartesian ρ q.1 q.2) hchart).div hdn hn⟩

theorem actual_factors_deck (F G : (ℂ × ℂ) → ℂ) (z : ℂ) (ρ : ℝ) (θ y : ℂ) (n : ℤ) :
    plusFactor F z ρ (θ+(n : ℂ)*(2*(Real.pi : ℂ))) y=plusFactor F z ρ θ y ∧
      minusFactor G z ρ (θ+(n : ℂ)*(2*(Real.pi : ℂ))) y=minusFactor G z ρ θ y := by
  unfold plusFactor minusFactor
  rw [polarCartesian_deck, (polar_factors_deck θ n).1, (polar_factors_deck θ n).2]
  exact ⟨rfl,rfl⟩

end ABCFlow.Annular

