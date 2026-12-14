/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularFactorGeometry
import ABCFlow.AnnularLogCoordinates

/-! A single center-independent logarithmic annular lift, with exact
physical reconstruction, real trace, joint holomorphy and deck equivariance. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open RealComplexMultilinear

def annularLift (F G : (ℂ × ℂ) → ℂ) (α ρ : ℝ) (p : ℂ × ℂ) : ℂ × ℂ :=
  let A := plusFactor F (polarPlus (α : ℂ)) ρ p.1 p.2
  let B := minusFactor G (polarPlus (α : ℂ)) ρ p.1 p.2
  (p.1+(α : ℂ)+angleIncrement A B,p.2*Complex.exp (radialLog A B))

theorem polarPlus_add (u v : ℂ) : polarPlus (u+v)=polarPlus u*polarPlus v := by
  unfold polarPlus
  rw [add_mul, Complex.exp_add]

theorem logarithmic_polar_identity (ρ α : ℝ) (θ y B : ℂ) {A : ℂ} (hA : A ≠ 0) :
    (ρ : ℂ)*(y*Complex.exp (radialLog A B))*
        polarPlus (θ+(α : ℂ)+angleIncrement A B)=
      (polarPlus (α : ℂ)*((ρ : ℂ)*y*polarPlus θ))*A := by
  calc
    _ = (polarPlus (α : ℂ)*((ρ : ℂ)*y*polarPlus θ))*
        (Complex.exp (radialLog A B)*Complex.exp (angleIncrement A B*Complex.I)) := by
      rw [polarPlus_add, polarPlus_add]
      unfold polarPlus
      ring
    _ = _ := by rw [exponential_reconstruction B hA]

theorem annularLift_physical_trace {K : ℂ → ℂ} {F G : (ℂ × ℂ) → ℂ}
    {r α ρ θ y M : ℝ}
    (htrace : ∀ w : ℂ, ‖w‖ ≤ r → F (realSlice w)=K w ∧ G (realSlice w)=star (K w))
    (hρ : 0 ≤ ρ) (hy : |y| ≤ M) (hdom : ρ*M ≤ r)
    (hA : plusFactor F (polarPlus (α : ℂ)) ρ (θ : ℂ) (y : ℂ) ≠ 0)
    (hd : polarPlus (α : ℂ)*((ρ : ℂ)*(y : ℂ)*polarPlus (θ : ℂ)) ≠ 0) :
    (ρ : ℂ)*(annularLift F G α ρ ((θ : ℂ),(y : ℂ))).2*
        polarPlus (annularLift F G α ρ ((θ : ℂ),(y : ℂ))).1=
      K ((ρ : ℂ)*(y : ℂ)*polarPlus (θ : ℂ)) := by
  unfold annularLift
  rw [logarithmic_polar_identity ρ α _ _ _ hA]
  rw [(actual_factors_real_trace htrace hρ hy hdom).1]
  exact mul_div_cancel₀ _ hd

theorem annularLift_real {K : ℂ → ℂ} {F G : (ℂ × ℂ) → ℂ}
    {r α ρ θ y M : ℝ}
    (htrace : ∀ w : ℂ, ‖w‖ ≤ r → F (realSlice w)=K w ∧ G (realSlice w)=star (K w))
    (hρ : 0 ≤ ρ) (hy : |y| ≤ M) (hdom : ρ*M ≤ r)
    (hA : ‖plusFactor F (polarPlus (α : ℂ)) ρ (θ : ℂ) (y : ℂ)-1‖ ≤ 1/2) :
    let A := plusFactor F (polarPlus (α : ℂ)) ρ (θ : ℂ) (y : ℂ)
    annularLift F G α ρ ((θ : ℂ),(y : ℂ))=
      (((θ+α+(Complex.log A).im : ℝ) : ℂ),
        ((y*Real.exp (Complex.log A).re : ℝ) : ℂ)) := by
  dsimp only
  have hc := actual_factors_real_conjugate htrace hρ hy hdom
    (z := polarPlus (α : ℂ)) (θ := θ)
  have hl := conjugate_log_coordinates hA
  unfold annularLift
  dsimp only
  rw [hc, hl.1, hl.2]
  simp only [Complex.ofReal_add, Complex.ofReal_mul, Complex.ofReal_exp]

theorem annularLift_analyticAt {F G : (ℂ × ℂ) → ℂ} {α ρ r : ℝ}
    (p : ℂ × ℂ) (hF : AnalyticOnNhd ℂ F (Metric.closedBall 0 r))
    (hG : AnalyticOnNhd ℂ G (Metric.closedBall 0 r))
    (hdom : ‖polarCartesian ρ p.1 p.2‖ ≤ r)
    (hp : polarPlus (α : ℂ)*((ρ : ℂ)*p.2*polarPlus p.1) ≠ 0)
    (hn : star (polarPlus (α : ℂ))*((ρ : ℂ)*p.2*polarMinus p.1) ≠ 0)
    (hA : ‖plusFactor F (polarPlus (α : ℂ)) ρ p.1 p.2-1‖ ≤ 1/2)
    (hB : ‖minusFactor G (polarPlus (α : ℂ)) ρ p.1 p.2-1‖ ≤ 1/2) :
    AnalyticAt ℂ (annularLift F G α ρ) p := by
  have ha := actual_factors_analyticAt p hF hG hdom hp hn
  have hangle := angleIncrement_analyticAt ha.1 ha.2 (near_one_slit hA) (near_one_slit hB)
  have hradial := radialLog_analyticAt ha.1 ha.2 (near_one_slit hA) (near_one_slit hB)
  exact ((analyticAt_fst.add analyticAt_const).add hangle).prod
    (analyticAt_snd.mul hradial.cexp')

theorem annularLift_deck (F G : (ℂ × ℂ) → ℂ) (α ρ : ℝ) (θ y : ℂ) (n : ℤ) :
    annularLift F G α ρ (θ+(n : ℂ)*(2*(Real.pi : ℂ)),y)=
      ((annularLift F G α ρ (θ,y)).1+(n : ℂ)*(2*(Real.pi : ℂ)),
        (annularLift F G α ρ (θ,y)).2) := by
  have hd := actual_factors_deck F G (polarPlus (α : ℂ)) ρ θ y n
  unfold annularLift
  dsimp only
  rw [hd.1, hd.2]
  apply Prod.ext
  · ring
  · rfl

end ABCFlow.Annular

