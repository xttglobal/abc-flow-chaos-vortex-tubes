/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMQuarterReturn

/-! Fixed-time spatial derivatives of the actual scaled flow. The numerical
matrix equals the physical spatial derivative; only space, not time, is scaled.
Four actual quarter points reconstruct the monodromy without matrix inversion. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow

def scaledSpatialDerivative (t : ℝ) (x : Space) : Space →L[ℝ] Space :=
  flowDerivative t (Real.pi • x)
def scaledSpatialMatrix (t : ℝ) (x : Space) : Matrix (Fin 3) (Fin 3) ℝ :=
  LinearMap.toMatrix' (scaledSpatialDerivative t x).toLinearMap

theorem scaledFlow_hasFDerivAt_spatial (t : ℝ) (x : Space) :
    HasFDerivAt (scaledFlow t) (scaledSpatialDerivative t x) x := by
  have h := ((coverFlow_differentiable t (Real.pi • x)).hasFDerivAt.comp x
    ((hasFDerivAt_id x).const_smul Real.pi)).const_smul Real.pi⁻¹
  change HasFDerivAt (scaledFlow t)
    (Real.pi⁻¹ • (scaledSpatialDerivative t x).comp
      (Real.pi • ContinuousLinearMap.id ℝ Space)) x at h
  convert h using 1
  ext u
  simp [ContinuousLinearMap.comp_apply, map_smul, smul_smul, Real.pi_ne_zero]

theorem scaledSpatialDerivative_add (s t : ℝ) (x : Space) :
    scaledSpatialDerivative (s+t) x =
      (scaledSpatialDerivative s (scaledFlow t x)).comp (scaledSpatialDerivative t x) := by
  simp only [scaledSpatialDerivative, flowDerivative_add, pi_smul_scaledFlow]

@[simp] theorem scaledSpatialMatrix_zero (x : Space) : scaledSpatialMatrix 0 x = 1 := by
  simp [scaledSpatialMatrix, scaledSpatialDerivative]

theorem scaledSpatialMatrix_add (s t : ℝ) (x : Space) :
    scaledSpatialMatrix (s+t) x =
      scaledSpatialMatrix s (scaledFlow t x) * scaledSpatialMatrix t x := by
  have h := congrArg (fun L : Space →L[ℝ] Space => LinearMap.toMatrix' L.toLinearMap)
    (scaledSpatialDerivative_add s t x)
  change scaledSpatialMatrix (s+t) x = LinearMap.toMatrix'
    ((scaledSpatialDerivative s (scaledFlow t x)).toLinearMap.comp
      (scaledSpatialDerivative t x).toLinearMap) at h
  rw [LinearMap.toMatrix'_comp] at h
  exact h

theorem scaledSpatialMatrix_inverse (t : ℝ) (x : Space) :
    scaledSpatialMatrix (-t) (scaledFlow t x) * scaledSpatialMatrix t x = 1 ∧
    scaledSpatialMatrix t x * scaledSpatialMatrix (-t) (scaledFlow t x) = 1 := by
  constructor
  · rw [← scaledSpatialMatrix_add, neg_add_cancel, scaledSpatialMatrix_zero]
  · have h := scaledSpatialMatrix_add t (-t) (scaledFlow t x)
    rw [← scaledFlow_add, neg_add_cancel, scaledFlow_zero, add_neg_cancel,
      scaledSpatialMatrix_zero] at h
    exact h.symm

theorem scaledSpatialMatrix_det (t : ℝ) (x : Space) :
    (scaledSpatialMatrix t x).det = 1 := coverFlow_det_derivative (Real.pi • x) t

namespace KAM

def quarterReversorLinear (r : Bool) : Space →L[ℝ] Space :=
  if r then ContinuousLinearMap.pi ![-ContinuousLinearMap.proj 0,
    ContinuousLinearMap.proj 1, -ContinuousLinearMap.proj 2]
  else ContinuousLinearMap.pi ![-ContinuousLinearMap.proj 0,
    -ContinuousLinearMap.proj 1, ContinuousLinearMap.proj 2]

@[simp] theorem quarterReversorLinear_apply (r : Bool) (u : Space) :
    quarterReversorLinear r u = if r then ![-u 0,u 1,-u 2] else ![-u 0,-u 1,u 2] := by
  cases r <;> ext i <;> fin_cases i <;> simp [quarterReversorLinear]

theorem quarterReversorLinear_involutive (r : Bool) (u : Space) :
    quarterReversorLinear r (quarterReversorLinear r u) = u := by
  cases r <;> ext i <;> fin_cases i <;> simp

theorem quarterReversor_hasFDerivAt (r : Bool) (x : Space) :
    HasFDerivAt (quarterReversor r) (quarterReversorLinear r) x := by
  cases r
  · apply hasFDerivAt_pi.mpr
    intro i
    fin_cases i
    · simpa [quarterReversor, quarterReversorLinear] using (hasFDerivAt_apply 0 x).const_sub (-1)
    · simpa [quarterReversor, quarterReversorLinear] using! (hasFDerivAt_apply 1 x).neg
    · simpa [quarterReversor, quarterReversorLinear] using hasFDerivAt_apply 2 x
  · apply hasFDerivAt_pi.mpr
    intro i
    fin_cases i
    · simpa [quarterReversor, quarterReversorLinear] using! (hasFDerivAt_apply 0 x).neg
    · simpa [quarterReversor, quarterReversorLinear] using hasFDerivAt_apply 1 x
    · simpa [quarterReversor, quarterReversorLinear] using (hasFDerivAt_apply 2 x).const_sub 1

theorem scaledSpatialDerivative_quarterReversor (r : Bool) (t : ℝ) (x : Space) :
    scaledSpatialDerivative t (quarterReversor r x) =
      ((quarterReversorLinear r).comp (scaledSpatialDerivative (-t) x)).comp
        (quarterReversorLinear r) := by
  have hleft := (scaledFlow_hasFDerivAt_spatial t (quarterReversor r x)).comp x
    (quarterReversor_hasFDerivAt r x)
  have hright := (quarterReversor_hasFDerivAt r (scaledFlow (-t) x)).comp x
    (scaledFlow_hasFDerivAt_spatial (-t) x)
  have he : scaledFlow t ∘ quarterReversor r = quarterReversor r ∘ scaledFlow (-t) :=
    funext fun y => scaledFlow_quarterReversor r t y
  rw [he] at hleft
  have hd := hleft.unique hright
  apply ContinuousLinearMap.ext
  intro u
  have h := congrArg (fun L : Space →L[ℝ] Space => L (quarterReversorLinear r u)) hd
  simpa only [ContinuousLinearMap.comp_apply, quarterReversorLinear_involutive] using h

def quarterLinearMatrix (r : Bool) : Matrix (Fin 3) (Fin 3) ℝ :=
  Matrix.diagonal (if r then ![-1,1,-1] else ![-1,-1,1])

theorem quarterReversorLinear_matrix (r : Bool) :
    LinearMap.toMatrix' (quarterReversorLinear r).toLinearMap = quarterLinearMatrix r := by
  ext i j
  cases r <;> fin_cases i <;> fin_cases j <;>
    simp [LinearMap.toMatrix'_apply, quarterReversorLinear_apply, quarterLinearMatrix, Pi.single_apply]

@[simp] theorem quarterLinearMatrix_square (r : Bool) :
    quarterLinearMatrix r * quarterLinearMatrix r = 1 := by
  cases r <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [quarterLinearMatrix, Matrix.mul_apply, Fin.sum_univ_three, Matrix.diagonal]

theorem quarterLinearMatrix_sandwich (r s : Bool) :
    quarterLinearMatrix r * quarterLinearMatrix s * quarterLinearMatrix r = quarterLinearMatrix s := by
  cases r <;> cases s <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [quarterLinearMatrix, Matrix.mul_apply, Fin.sum_univ_three, Matrix.diagonal]

theorem scaledSpatialMatrix_quarterReversor (r : Bool) (t : ℝ) (x : Space) :
    scaledSpatialMatrix t (quarterReversor r x) =
      quarterLinearMatrix r * scaledSpatialMatrix (-t) x * quarterLinearMatrix r := by
  have h := congrArg (fun L : Space →L[ℝ] Space => LinearMap.toMatrix' L.toLinearMap)
    (scaledSpatialDerivative_quarterReversor r t x)
  change scaledSpatialMatrix t (quarterReversor r x) = LinearMap.toMatrix'
    (((quarterReversorLinear r).toLinearMap.comp (scaledSpatialDerivative (-t) x).toLinearMap).comp
      (quarterReversorLinear r).toLinearMap) at h
  simpa only [LinearMap.toMatrix'_comp, quarterReversorLinear_matrix, scaledSpatialMatrix] using! h

theorem core_i_spatial_monodromy_square (b t : ℝ)
    (hx : scaledFlow t (chart .i ![0,b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0,b]) 2 = 1/2) :
    scaledSpatialMatrix (4*t) (chart .i ![0,b]) =
      (quarterLinearMatrix false * scaledSpatialMatrix (-t) (scaledFlow t (chart .i ![0,b])) *
        quarterLinearMatrix true * scaledSpatialMatrix t (chart .i ![0,b]))^2 := by
  let p := chart .i ![0,b]
  let q := scaledFlow t p
  let A := scaledSpatialMatrix t p
  let N := scaledSpatialMatrix (-t) q
  let L₀ := quarterLinearMatrix false
  let L₁ := quarterLinearMatrix true
  have hp : quarterReversor false p = p := by
    ext i
    fin_cases i <;> simp [p, quarterReversor] <;> norm_num
  have hq : quarterReversor true q = q := by
    have hx' : q 0 = 0 := hx
    have hz' : q 2 = 1/2 := hz
    ext i
    fin_cases i <;> simp [quarterReversor, hx', hz'] <;> norm_num
  have hminus : scaledFlow (-t) p = quarterReversor false q := by
    calc
      scaledFlow (-t) p = scaledFlow (-t) (quarterReversor false p) := by rw [hp]
      _ = quarterReversor false q := by rw [scaledFlow_quarterReversor, neg_neg]
  have htwo : scaledFlow (2*t) p = quarterReversor true p := by
    calc
      scaledFlow (2*t) p = scaledFlow t q := by dsimp [q]; rw [← scaledFlow_add]; congr 1; ring
      _ = scaledFlow t (quarterReversor true q) := by rw [hq]
      _ = quarterReversor true p := by rw [scaledFlow_quarterReversor]; dsimp [q]; rw [← scaledFlow_add]; simp
  have hthree : scaledFlow (3*t) p = quarterReversor true (quarterReversor false q) := by
    calc
      scaledFlow (3*t) p = scaledFlow t (scaledFlow (2*t) p) := by rw [← scaledFlow_add]; congr 1; ring
      _ = _ := by rw [htwo, scaledFlow_quarterReversor, hminus]
  have h₁ : scaledSpatialMatrix t q = L₁*N*L₁ := by
    have h := scaledSpatialMatrix_quarterReversor true t q
    rw [hq] at h
    exact h
  have hn : scaledSpatialMatrix (-t) p = L₀*A*L₀ := by
    have h := scaledSpatialMatrix_quarterReversor false (-t) p
    rw [hp, neg_neg] at h
    exact h
  have h₂ : scaledSpatialMatrix t (scaledFlow (2*t) p) = L₁*L₀*A*L₀*L₁ := by
    rw [htwo, scaledSpatialMatrix_quarterReversor, hn]
    simp only [L₁, mul_assoc]
  have h₃ : scaledSpatialMatrix t (scaledFlow (3*t) p) = L₀*N*L₀ := by
    rw [hthree, scaledSpatialMatrix_quarterReversor, scaledSpatialMatrix_quarterReversor, neg_neg, h₁]
    calc
      _ = (L₁*L₀*L₁)*N*(L₁*L₀*L₁) := by simp only [L₀, L₁, mul_assoc]
      _ = _ := by rw [quarterLinearMatrix_sandwich]
  have hM₂ : scaledSpatialMatrix (2*t) p = scaledSpatialMatrix t q * A := by
    rw [← scaledSpatialMatrix_add]
    congr 1
    ring
  have hM₃ : scaledSpatialMatrix (3*t) p =
      scaledSpatialMatrix t (scaledFlow (2*t) p) * scaledSpatialMatrix (2*t) p := by
    rw [← scaledSpatialMatrix_add]
    congr 1
    ring
  change scaledSpatialMatrix (4*t) p = (L₀*N*L₁*A)^2
  calc
    _ = scaledSpatialMatrix t (scaledFlow (3*t) p) * scaledSpatialMatrix (3*t) p := by
      rw [← scaledSpatialMatrix_add]; congr 1; ring
    _ = (L₀*N*L₀)*((L₁*L₀*A*L₀*L₁)*((L₁*N*L₁)*A)) := by rw [hM₃, hM₂, h₁, h₂, h₃]
    _ = L₀*N*(L₀*L₁*L₀)*A*L₀*(L₁*L₁)*N*L₁*A := by simp only [mul_assoc]
    _ = L₀*N*L₁*A*L₀*N*L₁*A := by
      rw [quarterLinearMatrix_sandwich, quarterLinearMatrix_square]
      simp only [mul_one]
      rfl
    _ = (L₀*N*L₁*A)^2 := by simp only [pow_two, mul_assoc]

end KAM
end ABCFlow
