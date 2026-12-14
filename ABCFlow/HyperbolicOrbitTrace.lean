/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicOrbitSymmetry
import ABCFlow.KAMReturnTrace
import Mathlib.LinearAlgebra.Matrix.Adjugate

/-! Two actual tangent columns suffice for the historical hyperbolic monodromy.
The formula uses reversibility, actual velocity transport, and Liouville. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.HyperbolicOrbit
open scoped Matrix
abbrev Mat3 := Matrix (Fin 3) (Fin 3) ℝ

def linearMatrix : Mat3 := !![-1,0,0; 0,0,-1; 0,-1,0]
def plusDirection : Space := ![0,1,-1]
def minusDirection : Space := ![0,1,1]
def plusEntry (H : Mat3) : ℝ := H 1 1-H 1 2-H 2 1+H 2 2

theorem linear_matrix : LinearMap.toMatrix' linear.toLinearMap=linearMatrix := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [LinearMap.toMatrix'_apply,linear_apply,linearMatrix,Pi.single_apply]

theorem reflection_trace (H N : Mat3) (hNH : N*H=1) (hHN : H*N=1) :
    (linearMatrix*N*linearMatrix*H).trace = -1+plusEntry H*plusEntry N := by
  have he : (linearMatrix*N*linearMatrix*H).trace = (N*H).trace -
      ((H*N) 1 1+(H*N) 2 2-(H*N) 1 2-(H*N) 2 1) -
      ((N*H) 1 1+(N*H) 2 2-(N*H) 1 2-(N*H) 2 1) +
      plusEntry H*plusEntry N := by
    simp [Matrix.trace,Matrix.mul_apply,Matrix.vecMul,dotProduct,
      Fin.sum_univ_three,linearMatrix,plusEntry]
    ring
  rw [he,hNH,hHN]
  norm_num [Matrix.trace,Fin.sum_univ_three,Matrix.one_apply,Fin.ext_iff]

theorem inverse_plus_entry (H N : Mat3) (hNH : N*H=1) (hdet : H.det=1)
    (f₀ f₁ g₀ g₁ : ℝ) (hf : f₀ ≠ 0)
    (hflow : H *ᵥ ![f₀,f₁,f₁] = ![g₀,g₁,g₁]) :
    plusEntry N = (g₀*(H 1 1+H 1 2+H 2 1+H 2 2)-
      2*g₁*(H 0 1+H 0 2))/f₀ := by
  have ha : H*H.adjugate=1 := by rw [Matrix.mul_adjugate,hdet,one_smul]
  have hn : N=H.adjugate := by
    calc
      N=N*1 := by simp
      _=N*(H*H.adjugate) := by rw [ha]
      _=(N*H)*H.adjugate := by rw [mul_assoc]
      _=H.adjugate := by rw [hNH,one_mul]
  have h0 := congrFun hflow 0
  have h1 := congrFun hflow 1
  have h2 := congrFun hflow 2
  simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_three,
    Matrix.cons_val_zero,Matrix.cons_val_one,Matrix.cons_val_two,
    Matrix.vecHead,Matrix.vecTail] at h0 h1 h2
  apply (eq_div_iff hf).mpr
  rw [hn]
  simp [plusEntry,Matrix.adjugate_fin_three]
  linear_combination (norm := ring_nf!)
    (H 1 1+H 1 2+H 2 1+H 2 2)*h0-(H 0 1+H 0 2)*(h1+h2)

theorem two_column_trace (H N : Mat3) (hNH : N*H=1) (hHN : H*N=1)
    (hdet : H.det=1) (f₀ f₁ g₀ g₁ : ℝ) (hf : f₀ ≠ 0)
    (hflow : H *ᵥ ![f₀,f₁,f₁] = ![g₀,g₁,g₁]) :
    (linearMatrix*N*linearMatrix*H).trace-1 = -2+
      ((H *ᵥ plusDirection) 1-(H *ᵥ plusDirection) 2)*
      (g₀*((H *ᵥ minusDirection) 1+(H *ᵥ minusDirection) 2)-
        2*g₁*(H *ᵥ minusDirection) 0)/f₀ := by
  rw [reflection_trace H N hNH hHN,inverse_plus_entry H N hNH hdet f₀ f₁ g₀ g₁ hf hflow]
  simp [Matrix.mulVec,dotProduct,Fin.sum_univ_three,plusDirection,minusDirection,plusEntry]
  ring

theorem field_fixed (b : Bool) (x : Space) (hx : reversor b x=x) :
    scaledField x 1=scaledField x 2 := by
  have h := congrFun (field_reversor b x) 1
  rw [hx] at h
  simpa [reverseVelocity] using h

theorem monodromy_matrix (a t : ℝ)
    (hx : scaledFlow t (start a) 0 = -3/4)
    (hyz : scaledFlow t (start a) 1+scaledFlow t (start a) 2=5/2) :
    scaledSpatialMatrix (2*t) (start a)=linearMatrix*
      scaledSpatialMatrix (-t) (scaledFlow t (start a))*linearMatrix*
      scaledSpatialMatrix t (start a) := by
  have hd := actual_monodromy a t hx hyz
  have h := congrArg (fun L : Space →L[ℝ] Space => LinearMap.toMatrix' L.toLinearMap) hd
  change scaledSpatialMatrix (2*t) (start a) = LinearMap.toMatrix'
    (LinearMap.comp (LinearMap.comp (LinearMap.comp linear.toLinearMap
      (scaledSpatialDerivative (-t) (scaledFlow t (start a))).toLinearMap)
      linear.toLinearMap) (scaledSpatialDerivative t (start a)).toLinearMap) at h
  simpa only [LinearMap.toMatrix'_comp,linear_matrix,scaledSpatialMatrix] using h

theorem actual_two_column_trace (a t : ℝ)
    (hx : scaledFlow t (start a) 0 = -3/4)
    (hyz : scaledFlow t (start a) 1+scaledFlow t (start a) 2=5/2)
    (hf : scaledField (start a) 0 ≠ 0) :
    (scaledSpatialMatrix (2*t) (start a)).trace-1 = -2+
      ((scaledSpatialDerivative t (start a) plusDirection) 1-
        (scaledSpatialDerivative t (start a) plusDirection) 2)*
      (scaledField (scaledFlow t (start a)) 0*
        ((scaledSpatialDerivative t (start a) minusDirection) 1+
          (scaledSpatialDerivative t (start a) minusDirection) 2)-
        2*scaledField (scaledFlow t (start a)) 1*
          (scaledSpatialDerivative t (start a) minusDirection) 0)/
      scaledField (start a) 0 := by
  have hs := field_fixed false (start a) (start_fixed a)
  have hq := field_fixed true (scaledFlow t (start a)) ((target_fixed_iff _).mpr ⟨hx,hyz⟩)
  have hv : scaledSpatialMatrix t (start a) *ᵥ scaledField (start a)=
      scaledField (scaledFlow t (start a)) := by
    simp only [scaledSpatialMatrix,LinearMap.toMatrix'_mulVec]
    exact scaledSpatialDerivative_velocity t (start a)
  have hp : scaledField (start a)=![scaledField (start a) 0,
      scaledField (start a) 1,scaledField (start a) 1] := by
    ext i; fin_cases i <;> simp [hs]
  have hqq : scaledField (scaledFlow t (start a))=
      ![scaledField (scaledFlow t (start a)) 0,
        scaledField (scaledFlow t (start a)) 1,scaledField (scaledFlow t (start a)) 1] := by
    ext i; fin_cases i <;> simp [hq]
  rw [hp,hqq] at hv
  have hi := scaledSpatialMatrix_inverse t (start a)
  rw [monodromy_matrix a t hx hyz]
  have h := two_column_trace _ _ hi.1 hi.2 (scaledSpatialMatrix_det t (start a))
    _ _ _ _ hf hv
  simpa only [scaledSpatialMatrix,LinearMap.toMatrix'_mulVec] using! h

end ABCFlow.HyperbolicOrbit
