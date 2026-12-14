/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ThirdVariationalTaylor
import ABCFlow.FlowThirdDerivative

/-! Taylor tails for transported source jets with nonzero initial curvature.
The mixed Hessian and old cubic terms are essential after the first step.
These semantic bounds support a compact two-parameter jet certificate; they
do not by themselves validate any numerical coefficient table. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.TimeTaylor

def transportedSecondImage (t : ℝ) (x u v h : Space) : Space :=
  flowHessian t x u v + flowDerivative t x h

def transportedThirdImage (t : ℝ) (x u v w huv huw hvw k : Space) : Space :=
  flowThirdDerivative t x u v w + flowHessian t x huv w +
    flowHessian t x v huw + flowHessian t x u hvw + flowDerivative t x k

def transportedSecondCoefficient (n : ℕ) (x u v h : Space) (i : Fin 3) : ℝ :=
  secondCoefficient n x u v i + fderiv ℝ (fun y => coefficient n y i) x h

def transportedThirdCoefficient (n : ℕ) (x u v w huv huw hvw k : Space) (i : Fin 3) : ℝ :=
  thirdCoefficient n x u v w i + secondCoefficient n x huv w i +
    secondCoefficient n x v huw i + secondCoefficient n x u hvw i +
    fderiv ℝ (fun y => coefficient n y i) x k

theorem transportedSecondImage_flow (s t : ℝ) (x u v : Space) :
    transportedSecondImage s (coverFlow t x) (flowDerivative t x u)
      (flowDerivative t x v) (flowHessian t x u v) = flowHessian (s+t) x u v :=
  (flowHessian_add s t x u v).symm

theorem transportedThirdImage_flow (s t : ℝ) (x u v w : Space) :
    transportedThirdImage s (coverFlow t x) (flowDerivative t x u)
      (flowDerivative t x v) (flowDerivative t x w)
      (flowHessian t x u v) (flowHessian t x u w) (flowHessian t x v w)
      (flowThirdDerivative t x u v w) = flowThirdDerivative (s+t) x u v w :=
  (flowThirdDerivative_add s t x u v w).symm

@[simp] theorem transportedSecondImage_zero (x u v h : Space) :
    transportedSecondImage 0 x u v h = h := by
  simp [transportedSecondImage]

@[simp] theorem transportedThirdImage_zero (x u v w huv huw hvw k : Space) :
    transportedThirdImage 0 x u v w huv huw hvw k = k := by
  simp [transportedThirdImage]

private theorem abs_five_le (a b c d e : ℝ) :
    |a+b+c+d+e| ≤ |a|+|b|+|c|+|d|+|e| := by
  have h2 := abs_add_le a b
  have h3 := (abs_add_le (a+b) c).trans (add_le_add h2 le_rfl)
  have h4 := (abs_add_le (a+b+c) d).trans (add_le_add h3 le_rfl)
  exact (abs_add_le (a+b+c+d) e).trans (add_le_add h4 le_rfl)

/-- A nonzero incoming Hessian contributes its own first-derivative tail. -/
theorem transportedSecondImage_error (n : ℕ) (x u v h : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1/2) :
    |transportedSecondImage t x u v h i -
      ∑ j ∈ Finset.range (n+1), t^j * transportedSecondCoefficient j x u v h i| ≤
      secondTail n (2*|t|) * (‖u‖*‖v‖) +
        (2*|t|)^(n+1)/(1-2*|t|) * ‖h‖ := by
  have h2 := coverFlow_hessian_apply_error n x u v i ht
  have h1 := coverFlow_fderiv_apply_error n x h i ht
  calc
    _ = |(flowHessian t x u v i - ∑ j ∈ Finset.range (n+1), t^j * secondCoefficient j x u v i) +
        (flowDerivative t x h i - ∑ j ∈ Finset.range (n+1),
          t^j * fderiv ℝ (fun y => coefficient j y i) x h)| := by
      congr 1
      simp only [transportedSecondImage, transportedSecondCoefficient, Pi.add_apply,
        mul_add, Finset.sum_add_distrib]
      ring
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add h2 h1)

/-- The cubic tail retains all three mixed Hessian norms and the incoming
cubic norm. Omitting either kind of term would invalidate later steps. -/
theorem transportedThirdImage_error (n : ℕ) (x u v w huv huw hvw k : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1/2) :
    |transportedThirdImage t x u v w huv huw hvw k i -
      ∑ j ∈ Finset.range (n+1), t^j * transportedThirdCoefficient j x u v w huv huw hvw k i| ≤
      thirdTail n (2*|t|) * (‖u‖*(‖v‖*‖w‖)) +
        secondTail n (2*|t|) * (‖huv‖*‖w‖ + ‖v‖*‖huw‖ + ‖u‖*‖hvw‖) +
        (2*|t|)^(n+1)/(1-2*|t|) * ‖k‖ := by
  have h3 := coverFlow_third_apply_error n x u v w i ht
  rw [← flowThirdDerivative_coordinate] at h3
  have h21 := coverFlow_hessian_apply_error n x huv w i ht
  have h22 := coverFlow_hessian_apply_error n x v huw i ht
  have h23 := coverFlow_hessian_apply_error n x u hvw i ht
  have h1 := coverFlow_fderiv_apply_error n x k i ht
  let p3 := ∑ j ∈ Finset.range (n+1), t^j * thirdCoefficient j x u v w i
  let p21 := ∑ j ∈ Finset.range (n+1), t^j * secondCoefficient j x huv w i
  let p22 := ∑ j ∈ Finset.range (n+1), t^j * secondCoefficient j x v huw i
  let p23 := ∑ j ∈ Finset.range (n+1), t^j * secondCoefficient j x u hvw i
  let p1 := ∑ j ∈ Finset.range (n+1), t^j * fderiv ℝ (fun y => coefficient j y i) x k
  calc
    _ = |(flowThirdDerivative t x u v w i-p3) + (flowHessian t x huv w i-p21) +
      (flowHessian t x v huw i-p22) + (flowHessian t x u hvw i-p23) +
      (flowDerivative t x k i-p1)| := by
      congr 1
      simp only [transportedThirdImage, transportedThirdCoefficient, Pi.add_apply,
        mul_add, Finset.sum_add_distrib, p3, p21, p22, p23, p1]
      ring
    _ ≤ |flowThirdDerivative t x u v w i-p3| + |flowHessian t x huv w i-p21| +
      |flowHessian t x v huw i-p22| + |flowHessian t x u hvw i-p23| +
      |flowDerivative t x k i-p1| := abs_five_le _ _ _ _ _
    _ ≤ _ := by
      have hh := add_le_add (add_le_add (add_le_add (add_le_add h3 h21) h22) h23) h1
      simpa only [p3, p21, p22, p23, p1, flowDerivative, mul_add, add_assoc] using hh

end ABCFlow.TimeTaylor

