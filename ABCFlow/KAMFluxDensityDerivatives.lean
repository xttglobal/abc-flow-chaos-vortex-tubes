/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMFluxPrimitiveJetBasis

/-! Explicit actual first and second derivatives of the oriented scaled flux
density. The exact section constant is fixed; no numerical core is substituted.
First derivatives cancel the density's inverse-pi factor; second derivatives
retain exactly one pi. All directional formulas hold at every Plane point. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM
open LocalJet

def densityA : Core → Plane → ℝ
  | .i, x => -Real.sin (Real.pi*x 0)
  | .ii, x => Real.sin (Real.pi*x 0) - Real.cos (Real.pi*x 0) -
      Real.cos (Real.pi*(sectionC+x 0+x 1)) - Real.sin (Real.pi*(sectionC+x 0+x 1))
def densityB : Core → Plane → ℝ
  | .i, x => Real.cos (Real.pi*x 1)
  | .ii, x => -Real.cos (Real.pi*x 1) + Real.sin (Real.pi*x 1) -
      Real.cos (Real.pi*(sectionC+x 0+x 1)) - Real.sin (Real.pi*(sectionC+x 0+x 1))
def densityAA : Core → Plane → ℝ
  | .i, x => -Real.pi * Real.cos (Real.pi*x 0)
  | .ii, x => Real.pi * (Real.cos (Real.pi*x 0) + Real.sin (Real.pi*x 0) +
      Real.sin (Real.pi*(sectionC+x 0+x 1)) - Real.cos (Real.pi*(sectionC+x 0+x 1)))
def densityAB : Core → Plane → ℝ
  | .i, _ => 0
  | .ii, x => Real.pi * (Real.sin (Real.pi*(sectionC+x 0+x 1)) -
      Real.cos (Real.pi*(sectionC+x 0+x 1)))
def densityBB : Core → Plane → ℝ
  | .i, x => -Real.pi * Real.sin (Real.pi*x 1)
  | .ii, x => Real.pi * (Real.sin (Real.pi*x 1) + Real.cos (Real.pi*x 1) +
      Real.sin (Real.pi*(sectionC+x 0+x 1)) - Real.cos (Real.pi*(sectionC+x 0+x 1)))

private theorem fderiv_of_line {f : Plane → ℝ} {x v : Plane} {r : ℝ}
    (hf : DifferentiableAt ℝ f x) (hr : HasDerivAt (fun t : ℝ => f (x+t • v)) r 0) :
    fderiv ℝ f x v = r := by
  have hp : HasDerivAt (fun t : ℝ => x+t • v) v 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v).const_add x
  have hf' : HasFDerivAt f (fderiv ℝ f x) (x+(0 : ℝ) • v) := by
    simpa using hf.hasFDerivAt
  have h := hf'.comp_hasDerivAt 0 hp
  change HasDerivAt (fun t : ℝ => f (x+t • v)) (fderiv ℝ f x v) 0 at h
  exact h.unique hr

private theorem line_coordinate (x v : Plane) (j : Fin 2) :
    HasDerivAt (fun t : ℝ => (x+t • v) j) (v j) 0 := by
  simpa only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, one_mul, id_eq] using!
    ((hasDerivAt_id (0 : ℝ)).mul_const (v j)).const_add (x j)

theorem density_fderiv (c : Core) (x v : Plane) :
    fderiv ℝ (density c) x v = densityA c x * v 0 + densityB c x * v 1 := by
  apply fderiv_of_line ((density_contDiff c 1).differentiable (by simp) x)
  have hA := (line_coordinate x v 0).const_mul Real.pi
  have hB := (line_coordinate x v 1).const_mul Real.pi
  have hD := (((line_coordinate x v 0).const_add sectionC).add
    (line_coordinate x v 1)).const_mul Real.pi
  cases c
  · have h := (hB.sin.add hA.cos).div_const Real.pi
    simp_rw [density_i]
    convert! h using 1 <;> simp [densityA,densityB] <;> field_simp <;> ring
  · have h := (((((hB.sin.neg.sub hA.cos).sub hD.sin).sub hB.cos).sub hA.sin).add hD.cos).div_const Real.pi
    simp_rw [density_ii]
    convert! h using 1 <;> simp [densityA,densityB] <;> field_simp <;> ring

theorem densityA_fderiv (c : Core) (x v : Plane) :
    fderiv ℝ (densityA c) x v = densityAA c x * v 0 + densityAB c x * v 1 := by
  have hf : DifferentiableAt ℝ (densityA c) x := by cases c <;> unfold densityA <;> fun_prop
  apply fderiv_of_line hf
  have hA := (line_coordinate x v 0).const_mul Real.pi
  have hD := (((line_coordinate x v 0).const_add sectionC).add
    (line_coordinate x v 1)).const_mul Real.pi
  cases c
  · have h := hA.sin.neg
    convert! h using 1 <;> simp [densityA,densityAA,densityAB] <;> ring
  · have h := ((hA.sin.sub hA.cos).sub hD.cos).sub hD.sin
    convert! h using 1 <;> simp [densityA,densityAA,densityAB] <;> ring

theorem densityB_fderiv (c : Core) (x v : Plane) :
    fderiv ℝ (densityB c) x v = densityAB c x * v 0 + densityBB c x * v 1 := by
  have hf : DifferentiableAt ℝ (densityB c) x := by cases c <;> unfold densityB <;> fun_prop
  apply fderiv_of_line hf
  have hB := (line_coordinate x v 1).const_mul Real.pi
  have hD := (((line_coordinate x v 0).const_add sectionC).add
    (line_coordinate x v 1)).const_mul Real.pi
  cases c
  · have h := hB.cos
    convert! h using 1 <;> simp [densityB,densityAB,densityBB] <;> ring
  · have h := ((hB.cos.neg.add hB.sin).sub hD.cos).sub hD.sin
    convert! h using 1 <;> simp [densityB,densityAB,densityBB] <;> ring

theorem density_second (c : Core) (x w v : Plane) :
    second (density c) x w v = densityAA c x * w 0 * v 0 +
      densityAB c x * (w 0*v 1+w 1*v 0) + densityBB c x * w 1 * v 1 := by
  rw [← first_fderiv (density_contDiff c 2).contDiffAt]
  have he : (fun y => fderiv ℝ (density c) y v) =
      (fun y => densityA c y * v 0 + densityB c y * v 1) :=
    funext (fun y => density_fderiv c y v)
  rw [he]
  have hA : DifferentiableAt ℝ (densityA c) x := by cases c <;> unfold densityA <;> fun_prop
  have hB : DifferentiableAt ℝ (densityB c) x := by cases c <;> unfold densityB <;> fun_prop
  have hd := (hA.hasFDerivAt.mul_const (v 0)).add (hB.hasFDerivAt.mul_const (v 1))
  change HasFDerivAt (fun y => densityA c y * v 0 + densityB c y * v 1) _ x at hd
  rw [hd.fderiv]
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul]
  rw [densityA_fderiv,densityB_fderiv]
  ring

theorem density_jet_basis (c : Core) (x : Plane) :
    fderiv ℝ (density c) x (fluxAxis 0) = densityA c x ∧
    fderiv ℝ (density c) x (fluxAxis 1) = densityB c x ∧
    second (density c) x (fluxAxis 0) (fluxAxis 0) = densityAA c x ∧
    second (density c) x (fluxAxis 0) (fluxAxis 1) = densityAB c x ∧
    second (density c) x (fluxAxis 1) (fluxAxis 1) = densityBB c x := by
  simp [density_fderiv,density_second,fluxAxis]

end ABCFlow.KAM

