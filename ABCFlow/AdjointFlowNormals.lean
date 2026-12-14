/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.VariationalODE
import ABCFlow.BankAExact
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Normed.Operator.NormedSpace

/-! The actual inverse spatial derivative transports normal covectors and
solves the adjoint variational equation. Nonvanishing and exact annihilator
transport are proved for the original complete ABC flow. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.AdjointFlowNormals

def backwardDerivative (t : ℝ) (x : Space) : Space →L[ℝ] Space :=
  flowDerivative (-t) (coverFlow t x)

theorem backward_forward (t : ℝ) (x : Space) :
    (backwardDerivative t x).comp (flowDerivative t x) = ContinuousLinearMap.id ℝ Space := by
  rw [backwardDerivative,← flowDerivative_add,neg_add_cancel,flowDerivative_zero]

theorem forward_backward (t : ℝ) (x : Space) :
    (flowDerivative t x).comp (backwardDerivative t x) = ContinuousLinearMap.id ℝ Space := by
  have hh := flowDerivative_add t (-t) (coverFlow t x)
  simpa only [add_neg_cancel,flowDerivative_zero,← Flow.map_add,neg_add_cancel,
    Flow.map_zero_apply,backwardDerivative] using hh.symm

def derivativeUnit (t : ℝ) (x : Space) : (Space →L[ℝ] Space)ˣ where
  val := flowDerivative t x
  inv := backwardDerivative t x
  val_inv := forward_backward t x
  inv_val := backward_forward t x

theorem inverse_eq (t : ℝ) (x : Space) :
    Ring.inverse (flowDerivative t x) = backwardDerivative t x :=
  Ring.inverse_unit (derivativeUnit t x)

theorem backwardDerivative_hasDerivAt (t : ℝ) (x : Space) :
    HasDerivAt (fun s => backwardDerivative s x)
      (-((backwardDerivative t x).comp (jacobian (coverFlow t x)))) t := by
  have hh := (hasFDerivAt_ringInverse (𝕜 := ℝ) (derivativeUnit t x)).comp_hasDerivAt t
    (flowDerivative_hasDerivAt x t)
  have hu : ((derivativeUnit t x)⁻¹).val = backwardDerivative t x := rfl
  have he : -(backwardDerivative t x *
      ((jacobian (coverFlow t x)).comp (flowDerivative t x)) * backwardDerivative t x) =
      -((backwardDerivative t x).comp (jacobian (coverFlow t x))) := by
    congr 1
    change ((backwardDerivative t x).comp
      ((jacobian (coverFlow t x)).comp (flowDerivative t x))).comp (backwardDerivative t x) = _
    rw [ContinuousLinearMap.comp_assoc,ContinuousLinearMap.comp_assoc,forward_backward,
      ContinuousLinearMap.comp_id]
  simpa only [Function.comp_def,ContinuousLinearMap.neg_apply,
    ContinuousLinearMap.mulLeftRight_apply,inverse_eq,hu,he] using hh

def transport (t : ℝ) (x : Space) (ℓ : Space →L[ℝ] ℝ) : Space →L[ℝ] ℝ :=
  ℓ.comp (backwardDerivative t x)

theorem transport_pairing (t : ℝ) (x v : Space) (ℓ : Space →L[ℝ] ℝ) :
    transport t x ℓ (flowDerivative t x v) = ℓ v := by
  change ℓ ((backwardDerivative t x).comp (flowDerivative t x) v) = ℓ v
  rw [backward_forward,ContinuousLinearMap.id_apply]

theorem transport_ne_zero (t : ℝ) (x : Space) {ℓ : Space →L[ℝ] ℝ} (hℓ : ℓ ≠ 0) :
    transport t x ℓ ≠ 0 := by
  intro h
  apply hℓ
  apply ContinuousLinearMap.ext
  intro v
  have hh := transport_pairing t x v ℓ
  rw [h,ContinuousLinearMap.zero_apply] at hh
  exact hh.symm

theorem transport_hasDerivAt (t : ℝ) (x : Space) (ℓ : Space →L[ℝ] ℝ) :
    HasDerivAt (fun s => transport s x ℓ)
      (-((transport t x ℓ).comp (jacobian (coverFlow t x)))) t := by
  have hh := (hasDerivAt_const t ℓ).clm_comp (backwardDerivative_hasDerivAt t x)
  simpa only [ContinuousLinearMap.zero_comp,zero_add,ContinuousLinearMap.comp_neg,
    transport,ContinuousLinearMap.comp_assoc] using hh

theorem annihilator_transport (t : ℝ) (x : Space) (ℓ : Space →L[ℝ] ℝ) (v : Space) :
    transport t x ℓ v = 0 ↔ ℓ (backwardDerivative t x v) = 0 := Iff.rfl

theorem transported_kernel (t : ℝ) (x : Space) (ℓ : Space →L[ℝ] ℝ) :
    LinearMap.ker (transport t x ℓ).toLinearMap =
      Submodule.map (flowDerivative t x).toLinearMap (LinearMap.ker ℓ.toLinearMap) := by
  ext v
  constructor
  · intro hv
    refine ⟨backwardDerivative t x v,hv,?_⟩
    change (flowDerivative t x).comp (backwardDerivative t x) v = v
    rw [forward_backward,ContinuousLinearMap.id_apply]
  · rintro ⟨w,hw,rfl⟩
    change transport t x ℓ (flowDerivative t x w) = 0
    rw [transport_pairing]
    exact hw

def axis (i : Fin 3) : Space := Pi.single i 1
def row (ℓ : Space →L[ℝ] ℝ) : Space := fun i => ℓ (axis i)

theorem row_pairing (ℓ : Space →L[ℝ] ℝ) (v : Space) : BankA.normalPair (row ℓ) v = ℓ v := by
  have hv : (∑ i : Fin 3, v i • axis i) = v := by
    ext j
    simp [axis,Pi.single_apply]
  calc
    BankA.normalPair (row ℓ) v = ∑ i : Fin 3, v i * ℓ (axis i) := by
      simp only [BankA.normalPair,row,mul_comm]
    _ = ℓ (∑ i : Fin 3, v i • axis i) := by simp only [map_sum,map_smul,smul_eq_mul]
    _ = ℓ v := congrArg ℓ hv

theorem row_ne_zero {ℓ : Space →L[ℝ] ℝ} (hℓ : ℓ ≠ 0) : row ℓ ≠ 0 := by
  intro h
  apply hℓ
  apply ContinuousLinearMap.ext
  intro v
  have hh := row_pairing ℓ v
  rw [h] at hh
  simpa [BankA.normalPair] using hh.symm

theorem normalPair_axis (n : Space) (i : Fin 3) : BankA.normalPair n (axis i) = n i := by
  simp [BankA.normalPair,axis,Pi.single_apply]

theorem row_adjoint (x : Space) (ℓ : Space →L[ℝ] ℝ) :
    row (-(ℓ.comp (jacobian x))) = BankA.normalField x (row ℓ) := by
  ext i
  have hh := BankA.normalField_pairing x (row ℓ) (axis i)
  rw [normalPair_axis,row_pairing] at hh
  change -ℓ (jacobian x (axis i)) = _
  linarith

theorem row_hasDerivAt {ℓ : ℝ → (Space →L[ℝ] ℝ)} {L : Space →L[ℝ] ℝ} {t : ℝ}
    (hℓ : HasDerivAt ℓ L t) : HasDerivAt (fun s => row (ℓ s)) (row L) t := by
  apply hasDerivAt_pi.mpr
  intro i
  simpa only [row,map_zero,add_zero] using hℓ.clm_apply (hasDerivAt_const t (axis i))

/-- The normal is a genuine nonvanishing solution of the exact coordinate
adjoint ODE used in the Bank A cone and angle arguments. -/
theorem actual_normal_ode (x : Space) (ℓ : Space →L[ℝ] ℝ) (t : ℝ) :
    HasDerivAt (fun s => row (transport s x ℓ))
      (BankA.normalField (coverFlow t x) (row (transport t x ℓ))) t := by
  simpa only [row_adjoint] using row_hasDerivAt (transport_hasDerivAt t x ℓ)

theorem actual_normal_nonzero (x : Space) {ℓ : Space →L[ℝ] ℝ} (hℓ : ℓ ≠ 0) (t : ℝ) :
    row (transport t x ℓ) ≠ 0 := row_ne_zero (transport_ne_zero t x hℓ)

end ABCFlow.AdjointFlowNormals
