/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserSharpMajorant
import ABCFlow.MoserIntegerScale

/-! Independent radius and error ratios preserve the sharp small-twist budget. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser.Geometric

def radiusRatio : ℝ := 1 / 65536
def errorRatio : ℝ := 1 / 16777216

theorem ratio_bounds :
    0 < radiusRatio ∧ radiusRatio ≤ 1/8 ∧
    0 < errorRatio ∧ errorRatio ≤ 1/2 := by
  norm_num [radiusRatio, errorRatio]

theorem budget_step_identities (G J d : ℝ) {R : ℝ} (hR : R ≠ 0) :
    G * (128*J) * (radiusRatio*R) = (G*J*R)/512 ∧
    (128*J)*(errorRatio*d)/(radiusRatio*R) = (J*d/R)/2 ∧
    (128*J)*(errorRatio*d) = (J*d)/131072 := by
  dsimp [radiusRatio, errorRatio]
  constructor
  · ring
  constructor
  · field_simp [hR]
    <;> ring
  · ring

theorem sharp_contraction {G J d R : ℝ} (hd : 0 ≤ d) (hR : 0 < R)
    (htwist : G*J*R ≤ 1/8192)
    (herror : J*d/R ≤ errorRatio/576) :
    8*G*J*d*(radiusRatio*R) + 144*J*d^2/R +
      48*d*((radiusRatio*R)/R)^2 ≤ errorRatio*d := by
  have h₁ : 8*G*J*d*(radiusRatio*R) ≤ errorRatio*d/4 := by
    calc
      _ = (8*radiusRatio*d)*(G*J*R) := by ring
      _ ≤ (8*radiusRatio*d)*(1/8192) :=
        mul_le_mul_of_nonneg_left htwist (by unfold radiusRatio; positivity)
      _ = _ := by norm_num [radiusRatio, errorRatio]; ring
  have h₂ : 144*J*d^2/R ≤ errorRatio*d/4 := by
    calc
      _ = (144*d)*(J*d/R) := by ring
      _ ≤ (144*d)*(errorRatio/576) :=
        mul_le_mul_of_nonneg_left herror (by positivity)
      _ = _ := by ring
  have h₃ : 48*d*((radiusRatio*R)/R)^2 ≤ errorRatio*d/4 := by
    rw [mul_div_cancel_right₀ _ hR.ne']
    norm_num [radiusRatio, errorRatio]
    linarith
  have hpos : 0 ≤ errorRatio*d := mul_nonneg ratio_bounds.2.2.1.le hd
  linarith

theorem propagate_gates {G J d R : ℝ} (hR : 0 < R)
    (htwist : G*J*R ≤ 1/8192)
    (herror : J*d/R ≤ errorRatio/576) :
    G*(128*J)*(radiusRatio*R) ≤ 1/8192 ∧
      (128*J)*(errorRatio*d)/(radiusRatio*R) ≤ errorRatio/576 := by
  have he := budget_step_identities G J d hR.ne'
  rw [he.1, he.2.1]
  constructor
  · linarith
  · have hp : 0 < errorRatio := ratio_bounds.2.2.1
    linarith

theorem local_margins {J d R : ℝ} (hR : 0 < R)
    (herror : J*d/R ≤ errorRatio/576) :
    J*d ≤ R/16 ∧ 5*J*d/R ≤ 1/8 ∧ radiusRatio*R ≤ R/8 := by
  have hh := (div_le_iff₀ hR).mp herror
  have he : errorRatio/576 ≤ 1/40 := by norm_num [errorRatio]
  have hr := mul_le_mul_of_nonneg_right he hR.le
  refine ⟨by linarith, ?_, ?_⟩
  · have hm : 5*(J*d/R) ≤ 5*(1/40) :=
      mul_le_mul_of_nonneg_left (herror.trans he) (by norm_num)
    calc
      5*J*d/R = 5*(J*d/R) := by ring
      _ ≤ 5*(1/40) := hm
      _ = 1/8 := by norm_num
  · have hm := mul_le_mul_of_nonneg_right ratio_bounds.2.1 hR.le
    nlinarith only [hm]

theorem angular_reserve_step {G R q : ℝ} (hR : 0 ≤ R) (hG : 0 ≤ G)
    (hwidth : (1+G)*R ≤ 8*q) :
    (1+G)*(radiusRatio*R) ≤ 8*(q/2) := by
  have hm := mul_le_mul_of_nonneg_right
    (show radiusRatio ≤ 1/2 by norm_num [radiusRatio])
    (show 0 ≤ (1+G)*R by positivity)
  nlinarith only [hm, hwidth]

end ABCFlow.Moser.Geometric

