/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.OrientedEllipticBasis
import Mathlib.Analysis.Calculus.ContDiff.Basic

/-! Continuous real-linear coordinates for the explicit oriented basis.
The exact inverse produces a continuous linear equivalence, so composition
preserves actual iterated derivatives without a global smoothness assumption. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.OrientedEllipticBasis

def matrixCLM (M : Mat2) : R2 →L[ℝ] R2 :=
  ContinuousLinearMap.pi fun i =>
    M i 0 • ContinuousLinearMap.proj 0 + M i 1 • ContinuousLinearMap.proj 1
def complexPairCLM : R2 →L[ℝ] ℂ :=
  Complex.ofRealCLM.comp (ContinuousLinearMap.proj 0) +
    Complex.I • Complex.ofRealCLM.comp (ContinuousLinearMap.proj 1)
def realPairCLM : ℂ →L[ℝ] R2 :=
  ContinuousLinearMap.pi ![Complex.reCLM,Complex.imCLM]
def coordinateCLM (M : Mat2) (z : ℂ) : R2 →L[ℝ] ℂ :=
  complexPairCLM.comp (matrixCLM (basisMatrix M z))
def inverseCoordinateCLM (M : Mat2) (z : ℂ) : ℂ →L[ℝ] R2 :=
  (matrixCLM (inverseMatrix M z)).comp realPairCLM

theorem matrixCLM_apply (M : Mat2) (v : R2) : matrixCLM M v=M.mulVec v := by
  ext i
  simp [matrixCLM,Matrix.mulVec,dotProduct,Fin.sum_univ_two]
theorem realPairCLM_apply (z : ℂ) : realPairCLM z=![z.re,z.im] := by
  ext i
  fin_cases i <;> rfl
private theorem pair_right (z : ℂ) : complexPairCLM (realPairCLM z)=z := by
  apply Complex.ext <;> simp [complexPairCLM,realPairCLM]
private theorem pair_left (v : R2) : realPairCLM (complexPairCLM v)=v := by
  ext i
  fin_cases i <;> simp [complexPairCLM,realPairCLM]

theorem coordinateCLM_apply (M : Mat2) (z : ℂ) (v : R2) :
    coordinateCLM M z v=coordinate M z v := by
  change complexPairCLM (matrixCLM (basisMatrix M z) v)=coordinate M z v
  rw [matrixCLM_apply,matrix_coordinate]
  exact pair_right (coordinate M z v)

theorem coordinateCLM_inverse (M : Mat2) (z : ℂ) (hσ : 0<sigma M z) (w : ℂ) :
    coordinateCLM M z (inverseCoordinateCLM M z w)=w := by
  obtain ⟨h,_⟩ := inverse_identities M z hσ
  change complexPairCLM (matrixCLM (basisMatrix M z)
    (matrixCLM (inverseMatrix M z) (realPairCLM w)))=w
  rw [matrixCLM_apply,matrixCLM_apply,Matrix.mulVec_mulVec,h,Matrix.one_mulVec]
  exact pair_right w
theorem inverseCoordinateCLM_coordinate (M : Mat2) (z : ℂ) (hσ : 0<sigma M z) (v : R2) :
    inverseCoordinateCLM M z (coordinateCLM M z v)=v := by
  obtain ⟨_,h⟩ := inverse_identities M z hσ
  change matrixCLM (inverseMatrix M z)
    (realPairCLM (complexPairCLM (matrixCLM (basisMatrix M z) v)))=v
  rw [pair_left,matrixCLM_apply,matrixCLM_apply,Matrix.mulVec_mulVec,h,Matrix.one_mulVec]

def coordinateEquiv (M : Mat2) (z : ℂ) (hσ : 0<sigma M z) : R2 ≃L[ℝ] ℂ where
  toLinearEquiv :=
    { (coordinateCLM M z).toLinearMap with
      invFun := inverseCoordinateCLM M z
      left_inv := inverseCoordinateCLM_coordinate M z hσ
      right_inv := coordinateCLM_inverse M z hσ }
  continuous_toFun := (coordinateCLM M z).continuous
  continuous_invFun := (inverseCoordinateCLM M z).continuous

/-- Specialization to the whole space of the unconditional equivalence rule.
It deliberately avoids the global ContDiff premise of the CLM-only API. -/
theorem equiv_iterated_comp_right {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup G] [NormedSpace ℝ G]
    (g : G ≃L[ℝ] E) (f : E → F) (x : G) (n : ℕ) :
    iteratedFDeriv ℝ n (f ∘ g) x =
      (iteratedFDeriv ℝ n f (g x)).compContinuousLinearMap (fun _ => g) := by
  have h := g.iteratedFDerivWithin_comp_right f (s := Set.univ)
    uniqueDiffOn_univ (Set.mem_univ (g x)) n
  simpa only [Set.preimage_univ,iteratedFDerivWithin_univ] using h

theorem normalized_iterated (M : Mat2) (z : ℂ) (hσ : 0<sigma M z)
    (f : R2 → R2) (n : ℕ) (w : ℂ) (d : Fin n → ℂ) :
    iteratedFDeriv ℝ n
      (fun v => coordinateCLM M z (f (inverseCoordinateCLM M z v))) w d =
    coordinateCLM M z (iteratedFDeriv ℝ n f (inverseCoordinateCLM M z w)
      (fun j => inverseCoordinateCLM M z (d j))) := by
  let e := coordinateEquiv M z hσ
  change iteratedFDeriv ℝ n (e ∘ (f ∘ e.symm)) w d =
    e (iteratedFDeriv ℝ n f (e.symm w) (fun j => e.symm (d j)))
  rw [e.iteratedFDeriv_comp_left,equiv_iterated_comp_right]
  rfl

end ABCFlow.OrientedEllipticBasis

