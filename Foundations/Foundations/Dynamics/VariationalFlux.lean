/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# Variational flux and affine section Jacobians

The coordinate determinant argument for the flux identity and its determinant-one
corollary in Section 4.4.1 of the paper. The matrix ODE proof is the
three-dimensional Liouville identity, valid also at singular matrices. The
section theorem uses the actual variable-time flow map and its derivatives.

All curves below use the sup norm; matrices use the elementwise norm.
The endpoint time derivative is an ordinary derivative: a derivative only
within an arbitrary convex set does not identify a time partial derivative.
-/

namespace Foundations.Dynamics
open Filter Set
open scoped Matrix Topology Matrix.Norms.Elementwise
abbrev Space := Fin 3 → ℝ
abbrev Plane := Fin 2 → ℝ
abbrev Mat3 := Matrix (Fin 3) (Fin 3) ℝ
abbrev Mat2 := Matrix (Fin 2) (Fin 2) ℝ

def columns3 (a b c : Space) : Mat3 := fun i j => ![a, b, c] j i
noncomputable def triple (a b c : Space) : ℝ := (columns3 a b c).det
noncomputable def flux (X : Space → Space) (x v w : Space) : ℝ := triple (X x) v w
noncomputable def jac (X : Space → Space) (x : Space) : Mat3 :=
  LinearMap.toMatrix' (fderiv ℝ X x).toLinearMap
def chart (b e₁ e₂ : Space) (y : Plane) : Space := b + y 0 • e₁ + y 1 • e₂

lemma eq_of_zero_deriv {I : Set ℝ} (hI : Convex ℝ I) {s t : ℝ}
    (hs : s ∈ I) (ht : t ∈ I) {f : ℝ → ℝ}
    (hf : ∀ r ∈ I, HasDerivWithinAt f 0 I r) : f t = f s := by
  have h := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le hf (fun _ _ => le_refl ‖(0 : ℝ)‖) hI hs ht
  simpa [sub_eq_zero] using h

lemma coord_deriv {I : Set ℝ} {r : ℝ} {f : ℝ → Space} {v : Space}
    (h : HasDerivWithinAt f v I r) (i : Fin 3) :
    HasDerivWithinAt (fun t => f t i) (v i) I r := by
  exact (ContinuousLinearMap.proj i).hasFDerivAt.comp_hasDerivWithinAt r h

lemma matrix_coord_deriv {I : Set ℝ} {r : ℝ} {f : ℝ → Mat3} {v : Mat3}
    (h : HasDerivWithinAt f v I r) (i j : Fin 3) :
    HasDerivWithinAt (fun t => f t i j) (v i j) I r := by
  exact coord_deriv ((ContinuousLinearMap.proj i).hasFDerivAt.comp_hasDerivWithinAt r h) j

lemma det_deriv {I : Set ℝ} {r : ℝ} {M : ℝ → Mat3} {A : Mat3}
    (h : HasDerivWithinAt M (A * M r) I r) :
    HasDerivWithinAt (fun t => (M t).det) (A.trace * (M r).det) I r := by
  have d := matrix_coord_deriv h
  have hd := (((d 0 0).mul (d 1 1)).mul (d 2 2)).sub
    (((d 0 0).mul (d 1 2)).mul (d 2 1))
  have hd := (hd.sub (((d 0 1).mul (d 1 0)).mul (d 2 2))).add
    (((d 0 1).mul (d 1 2)).mul (d 2 0))
  have hd := (hd.add (((d 0 2).mul (d 1 0)).mul (d 2 1))).sub
    (((d 0 2).mul (d 1 1)).mul (d 2 0))
  convert hd using 1
  all_goals try rfl
  all_goals try funext z
  all_goals simp [Matrix.det_fin_three, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals ring

/-- Liouville determinant conservation on an arbitrary convex time set. -/
theorem det_eq_of_trace_zero
    {I : Set ℝ} (hI : Convex ℝ I) {s t : ℝ} (hs : s ∈ I) (ht : t ∈ I)
    {A M : ℝ → Mat3}
    (hM : IsIntegralCurveOn M (fun r N => A r * N) I)
    (hA : ∀ r ∈ I, Matrix.trace (A r) = 0) :
    Matrix.det (M t) = Matrix.det (M s) := by
  apply eq_of_zero_deriv hI hs ht
  intro r hr
  simpa [hA r hr] using det_deriv (hM r hr)

/-- The adjoint and variational equations preserve their dual pairing. -/
theorem pairing_eq_of_adjoint
    {I : Set ℝ} (hI : Convex ℝ I) {s t : ℝ} (hs : s ∈ I) (ht : t ∈ I)
    {A : ℝ → Mat3} {v n : ℝ → Space}
    (hv : IsIntegralCurveOn v (fun r z => (A r).mulVec z) I)
    (hn : IsIntegralCurveOn n (fun r z => -((A r).transpose.mulVec z)) I) :
    (∑ i, n t i * v t i) = ∑ i, n s i * v s i := by
  apply eq_of_zero_deriv hI hs ht
  intro r hr
  have hd := HasDerivWithinAt.fun_sum (u := Finset.univ)
    (fun i _ => (coord_deriv (hn r hr) i).mul (coord_deriv (hv r hr) i))
  convert hd using 1
  all_goals try rfl
  all_goals simp [Matrix.mulVec, dotProduct, Matrix.transpose_apply, Fin.sum_univ_succ]
  all_goals ring

lemma triple_add_self (a v w : Space) (c d : ℝ) :
    triple a (v + c • a) (w + d • a) = triple a v w := by
  simp [triple, columns3, Matrix.det_fin_three]
  ring

lemma triple_basis (a e₁ e₂ : Space) (B : Mat2) :
    triple a (B 0 0 • e₁ + B 1 0 • e₂) (B 0 1 • e₁ + B 1 1 • e₂) =
      triple a e₁ e₂ * B.det := by
  simp [triple, columns3, Matrix.det_fin_three, Matrix.det_fin_two]
  ring

lemma columns3_mul (A : Mat3) (a b c : Space) :
    A * columns3 a b c = columns3 (A.mulVec a) (A.mulVec b) (A.mulVec c) := by
  ext i j
  fin_cases j <;> simp [columns3, Matrix.mul_apply, Matrix.mulVec, dotProduct]

lemma columns3_deriv {I : Set ℝ} {r : ℝ} {a b c : ℝ → Space} {a' b' c' : Space}
    (ha : HasDerivWithinAt a a' I r) (hb : HasDerivWithinAt b b' I r)
    (hc : HasDerivWithinAt c c' I r) :
    HasDerivWithinAt (fun t => columns3 (a t) (b t) (c t)) (columns3 a' b' c') I r := by
  apply hasDerivWithinAt_pi.mpr
  intro i
  apply hasDerivWithinAt_pi.mpr
  intro j
  fin_cases j
  · exact coord_deriv ha i
  · exact coord_deriv hb i
  · exact coord_deriv hc i

/-- Flux conservation for the actual field and two variational solutions; the field column
solves the same linear equation by the chain rule (Section 4.4.1 of the paper). -/
theorem flux_eq_of_variational
    {I : Set ℝ} (hI : Convex ℝ I) {s t : ℝ} (hs : s ∈ I) (ht : t ∈ I)
    {X : Space → Space} {q v w : ℝ → Space}
    (hX : ∀ r ∈ I, DifferentiableAt ℝ X (q r))
    (hq : IsIntegralCurveOn q (fun _ x => X x) I)
    (hv : IsIntegralCurveOn v (fun r z => fderiv ℝ X (q r) z) I)
    (hw : IsIntegralCurveOn w (fun r z => fderiv ℝ X (q r) z) I)
    (hdiv : ∀ r ∈ I, Matrix.trace (jac X (q r)) = 0) :
    flux X (q t) (v t) (w t) = flux X (q s) (v s) (w s) := by
  apply det_eq_of_trace_zero hI hs ht (A := fun r => jac X (q r))
    (M := fun r => columns3 (X (q r)) (v r) (w r)) _ hdiv
  intro r hr
  change HasDerivWithinAt _ (jac X (q r) * columns3 (X (q r)) (v r) (w r)) I r
  rw [columns3_mul]
  simp only [jac, LinearMap.toMatrix'_mulVec, ContinuousLinearMap.coe_coe]
  exact columns3_deriv ((hX r hr).hasFDerivAt.comp_hasDerivWithinAt r (hq r hr))
    (hv r hr) (hw r hr)


noncomputable def chartLinear (e₁ e₂ : Space) : Plane →L[ℝ] Space :=
  (ContinuousLinearMap.proj 0).smulRight e₁ + (ContinuousLinearMap.proj 1).smulRight e₂

lemma chart_hasFDerivAt (b e₁ e₂ : Space) (y : Plane) :
    HasFDerivAt (chart b e₁ e₂) (chartLinear e₁ e₂) y := by
  simpa [chart, chartLinear, add_assoc] using
    ((hasFDerivAt_const b y).add
      (((ContinuousLinearMap.proj 0 : Plane →L[ℝ] ℝ).hasFDerivAt.smul_const e₁).add
        ((ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ).hasFDerivAt.smul_const e₂)))

/-- The differential of the actual variable-time map, with its time partial identified
by the supplied ordinary derivative. No return-derivative formula is assumed. -/
lemma variable_time_derivative
    (Φ : ℝ → Space → Space) (τ : Plane → ℝ) (χ : Plane → Space) (y : Plane)
    (V : Space) (hjoint : DifferentiableAt ℝ (fun p : ℝ × Space => Φ p.1 p.2)
      (τ y, χ y))
    (htime : HasDerivAt (fun r => Φ r (χ y)) V (τ y))
    (hτ : DifferentiableAt ℝ τ y) (hχ : DifferentiableAt ℝ χ y) (u : Plane) :
    fderiv ℝ (fun z => Φ (τ z) (χ z)) y u =
      fderiv ℝ (Φ (τ y)) (χ y) (fderiv ℝ χ y u) + (fderiv ℝ τ y u) • V := by
  let J := fderiv ℝ (fun p : ℝ × Space => Φ p.1 p.2) (τ y, χ y)
  have hl := hjoint.hasFDerivAt.comp (τ y) (hasFDerivAt_prodMk_left (𝕜 := ℝ) (τ y) (χ y))
  have hr := hjoint.hasFDerivAt.comp (χ y) (hasFDerivAt_prodMk_right (𝕜 := ℝ) (τ y) (χ y))
  have hl' : ∀ c : ℝ, J (c, 0) = c • V := by
    intro c
    have hh := congrArg (fun L : ℝ →L[ℝ] Space => L c) (hl.unique htime.hasFDerivAt)
    simpa [J, ContinuousLinearMap.comp_apply] using hh
  have hr' : ∀ v : Space, J (0, v) = fderiv ℝ (Φ (τ y)) (χ y) v := by
    intro v
    exact congrArg (fun L : Space →L[ℝ] Space => L v) hr.fderiv.symm
  have hc := hjoint.hasFDerivAt.comp y (hτ.hasFDerivAt.prodMk hχ.hasFDerivAt)
  rw [show fderiv ℝ (fun z => Φ (τ z) (χ z)) y = _ from hc.fderiv]
  change J (fderiv ℝ τ y u, fderiv ℝ χ y u) = _
  rw [show (fderiv ℝ τ y u, fderiv ℝ χ y u) =
    (0, fderiv ℝ χ y u) + (fderiv ℝ τ y u, 0) by simp]
  rw [map_add, hr', hl']

/-- The signed flux Jacobian of an actual affine-section event map
(Section 4.4.1 of the paper). Neither event existence nor a first-return property is asserted. -/
theorem section_flux_jacobian
    (X : Space → Space) (Φ : ℝ → Space → Space)
    (b₀ e₀₁ e₀₂ b₁ e₁₁ e₁₂ : Space)
    (τ : Plane → ℝ) (P : Plane → Plane) (y : Plane)
    (I : Set ℝ) (hI : Convex ℝ I) (hzero : (0 : ℝ) ∈ I) (hτI : τ y ∈ I)
    (hzeroFlow : ∀ x, Φ 0 x = x)
    (hX : ∀ r ∈ I, DifferentiableAt ℝ X (Φ r (chart b₀ e₀₁ e₀₂ y)))
    (hflow : IsIntegralCurveOn (fun r => Φ r (chart b₀ e₀₁ e₀₂ y))
      (fun _ x => X x) I)
    (hvar : ∀ v : Space,
      IsIntegralCurveOn
        (fun r => fderiv ℝ (Φ r) (chart b₀ e₀₁ e₀₂ y) v)
        (fun r z => fderiv ℝ X (Φ r (chart b₀ e₀₁ e₀₂ y)) z) I)
    (hdiv : ∀ r ∈ I,
      Matrix.trace (jac X (Φ r (chart b₀ e₀₁ e₀₂ y))) = 0)
    (hjoint : DifferentiableAt ℝ (fun p : ℝ × Space => Φ p.1 p.2)
      (τ y, chart b₀ e₀₁ e₀₂ y))
    (htime : HasDerivAt (fun r => Φ r (chart b₀ e₀₁ e₀₂ y))
      (X (Φ (τ y) (chart b₀ e₀₁ e₀₂ y))) (τ y))
    (hτ : DifferentiableAt ℝ τ y) (hP : DifferentiableAt ℝ P y)
    (hevent : ∀ᶠ z in nhds y,
      chart b₁ e₁₁ e₁₂ (P z) = Φ (τ z) (chart b₀ e₀₁ e₀₂ z)) :
    flux X (chart b₁ e₁₁ e₁₂ (P y)) e₁₁ e₁₂ *
      Matrix.det (LinearMap.toMatrix' (fderiv ℝ P y).toLinearMap) =
      flux X (chart b₀ e₀₁ e₀₂ y) e₀₁ e₀₂ := by
  let x := chart b₀ e₀₁ e₀₂ y
  let a := X (Φ (τ y) x)
  let D := fderiv ℝ (Φ (τ y)) x
  let B := LinearMap.toMatrix' (fderiv ℝ P y).toLinearMap
  have hp := (chart_hasFDerivAt b₁ e₁₁ e₁₂ (P y)).comp y hP.hasFDerivAt
  have hd (u : Plane) :
      chartLinear e₁₁ e₁₂ (fderiv ℝ P y u) =
        D (chartLinear e₀₁ e₀₂ u) + (fderiv ℝ τ y u) • a := by
    have he := congrArg (fun L : Plane →L[ℝ] Space => L u) (Filter.EventuallyEq.fderiv_eq (𝕜 := ℝ) hevent)
    rw [show fderiv ℝ (fun z => chart b₁ e₁₁ e₁₂ (P z)) y = _ from hp.fderiv] at he
    rw [variable_time_derivative Φ τ (chart b₀ e₀₁ e₀₂) y a hjoint htime hτ
      (chart_hasFDerivAt b₀ e₀₁ e₀₂ y).differentiableAt u] at he
    rw [(chart_hasFDerivAt b₀ e₀₁ e₀₂ y).fderiv] at he
    exact he
  have hd₀ : B 0 0 • e₁₁ + B 1 0 • e₁₂ =
      D e₀₁ + (fderiv ℝ τ y (Pi.single 0 1)) • a := by
    simpa [B, LinearMap.toMatrix'_apply, chartLinear] using hd (Pi.single 0 1)
  have hd₁ : B 0 1 • e₁₁ + B 1 1 • e₁₂ =
      D e₀₂ + (fderiv ℝ τ y (Pi.single 1 1)) • a := by
    simpa [B, LinearMap.toMatrix'_apply, chartLinear] using hd (Pi.single 1 1)
  have hf := flux_eq_of_variational hI hzero hτI hX hflow (hvar e₀₁) (hvar e₀₂) hdiv
  have hinit : Φ 0 = id := funext hzeroFlow
  simp only [hinit, fderiv_id, ContinuousLinearMap.id_apply, id_eq] at hf
  have heq := Filter.EventuallyEq.eq_of_nhds hevent
  change flux X (chart b₁ e₁₁ e₁₂ (P y)) e₁₁ e₁₂ * B.det = _
  rw [heq]
  change triple a e₁₁ e₁₂ * B.det = _
  rw [← triple_basis a e₁₁ e₁₂ B, hd₀, hd₁, triple_add_self]
  exact hf

/-- Periodic deck identification gives the same-frame signed density identity
(Section 4.4.1 of the paper). The target base is `b + d`, so the coordinate map removes `d`. -/
theorem periodic_section_flux_jacobian
    (X : Space → Space) (Φ : ℝ → Space → Space)
    (b e₁ e₂ d : Space)
    (hperiod : ∀ x, X (x + d) = X x)
    (τ : Plane → ℝ) (P : Plane → Plane) (y : Plane)
    (I : Set ℝ) (hI : Convex ℝ I) (hzero : (0 : ℝ) ∈ I) (hτI : τ y ∈ I)
    (hzeroFlow : ∀ x, Φ 0 x = x)
    (hX : ∀ r ∈ I, DifferentiableAt ℝ X (Φ r (chart b e₁ e₂ y)))
    (hflow : IsIntegralCurveOn (fun r => Φ r (chart b e₁ e₂ y))
      (fun _ x => X x) I)
    (hvar : ∀ v : Space,
      IsIntegralCurveOn
        (fun r => fderiv ℝ (Φ r) (chart b e₁ e₂ y) v)
        (fun r z => fderiv ℝ X (Φ r (chart b e₁ e₂ y)) z) I)
    (hdiv : ∀ r ∈ I,
      Matrix.trace (jac X (Φ r (chart b e₁ e₂ y))) = 0)
    (hjoint : DifferentiableAt ℝ (fun p : ℝ × Space => Φ p.1 p.2)
      (τ y, chart b e₁ e₂ y))
    (htime : HasDerivAt (fun r => Φ r (chart b e₁ e₂ y))
      (X (Φ (τ y) (chart b e₁ e₂ y))) (τ y))
    (hτ : DifferentiableAt ℝ τ y) (hP : DifferentiableAt ℝ P y)
    (hevent : ∀ᶠ z in nhds y,
      chart (b + d) e₁ e₂ (P z) = Φ (τ z) (chart b e₁ e₂ z)) :
    flux X (chart b e₁ e₂ (P y)) e₁ e₂ *
      Matrix.det (LinearMap.toMatrix' (fderiv ℝ P y).toLinearMap) =
      flux X (chart b e₁ e₂ y) e₁ e₂ := by
  have h := section_flux_jacobian X Φ b e₁ e₂ (b + d) e₁ e₂ τ P y I hI hzero hτI
    hzeroFlow hX hflow hvar hdiv hjoint htime hτ hP hevent
  have hchart (z : Plane) : chart (b + d) e₁ e₂ z = chart b e₁ e₂ z + d := by
    simp only [chart]
    abel
  simpa only [flux, hchart, hperiod] using h

/-- At a fixed point with nonzero flux density, the actual periodically identified
section derivative has determinant one (Section 4.4.1 of the paper). -/
theorem periodic_section_det_eq_one
    (X : Space → Space) (Φ : ℝ → Space → Space)
    (b e₁ e₂ d : Space)
    (hperiod : ∀ x, X (x + d) = X x)
    (τ : Plane → ℝ) (P : Plane → Plane) (y : Plane)
    (I : Set ℝ) (hI : Convex ℝ I) (hzero : (0 : ℝ) ∈ I) (hτI : τ y ∈ I)
    (hzeroFlow : ∀ x, Φ 0 x = x)
    (hX : ∀ r ∈ I, DifferentiableAt ℝ X (Φ r (chart b e₁ e₂ y)))
    (hflow : IsIntegralCurveOn (fun r => Φ r (chart b e₁ e₂ y))
      (fun _ x => X x) I)
    (hvar : ∀ v : Space,
      IsIntegralCurveOn
        (fun r => fderiv ℝ (Φ r) (chart b e₁ e₂ y) v)
        (fun r z => fderiv ℝ X (Φ r (chart b e₁ e₂ y)) z) I)
    (hdiv : ∀ r ∈ I,
      Matrix.trace (jac X (Φ r (chart b e₁ e₂ y))) = 0)
    (hjoint : DifferentiableAt ℝ (fun p : ℝ × Space => Φ p.1 p.2)
      (τ y, chart b e₁ e₂ y))
    (htime : HasDerivAt (fun r => Φ r (chart b e₁ e₂ y))
      (X (Φ (τ y) (chart b e₁ e₂ y))) (τ y))
    (hτ : DifferentiableAt ℝ τ y) (hP : DifferentiableAt ℝ P y)
    (hevent : ∀ᶠ z in nhds y,
      chart (b + d) e₁ e₂ (P z) = Φ (τ z) (chart b e₁ e₂ z))
    (hfixed : P y = y) (hnonzero : flux X (chart b e₁ e₂ y) e₁ e₂ ≠ 0) :
    Matrix.det (LinearMap.toMatrix' (fderiv ℝ P y).toLinearMap) = 1 := by
  have h := periodic_section_flux_jacobian X Φ b e₁ e₂ d hperiod τ P y I hI hzero hτI
    hzeroFlow hX hflow hvar hdiv hjoint htime hτ hP hevent
  rw [hfixed] at h
  exact (mul_left_cancel₀ hnonzero) (h.trans (mul_one _).symm)

/-- A normal covector that annihilates the initial variational vector continues
annihilating it under the adjoint equation. -/
theorem pairing_zero_of_adjoint
    {I : Set ℝ} (hI : Convex ℝ I) {s t : ℝ} (hs : s ∈ I) (ht : t ∈ I)
    {A : ℝ → Mat3} {v n : ℝ → Space}
    (hv : IsIntegralCurveOn v (fun r z => (A r).mulVec z) I)
    (hn : IsIntegralCurveOn n (fun r z => -((A r).transpose.mulVec z)) I)
    (hzero : (∑ i, n s i * v s i) = 0) : (∑ i, n t i * v t i) = 0 :=
  (pairing_eq_of_adjoint hI hs ht hv hn).trans hzero

end Foundations.Dynamics
