/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMFluxDensityDerivatives
import ABCFlow.KAMFluxJetCoordinates

/-! Full arbitrary-direction flux Hessian/cubic formulas from actual fixed-anchor
basis jets and smooth symmetry. No factorials or inverse-germ jets enter. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM
open LocalJet

private theorem axis_decomposition (v : Plane) :
    v = v 0 • fluxAxis 0 + v 1 • fluxAxis 1 := by
  ext i; fin_cases i <;> simp [fluxAxis]

private theorem second_symm (c : Core) (a₀ : ℝ) (x u v : Plane) :
    second (straighten c a₀) x u v = second (straighten c a₀) x v u := by
  have hf : ContDiffAt ℝ 2 (straighten c a₀) x := (straighten_analyticAt c a₀ x).contDiffAt
  exact (hf.isSymmSndFDerivAt (by norm_num)).eq u v

private theorem third_swap_first (c : Core) (a₀ : ℝ) (x w u v : Plane) :
    third (straighten c a₀) x w u v = third (straighten c a₀) x u w v := by
  have hf : ContDiffAt ℝ 3 (straighten c a₀) x := (straighten_analyticAt c a₀ x).contDiffAt
  have hs := ((hf.fderiv_right (m := 2) (by norm_num)).isSymmSndFDerivAt (by norm_num)).eq w u
  exact congrArg (fun L => L v) hs

private theorem third_swap_last (c : Core) (a₀ : ℝ) (x w u v : Plane) :
    third (straighten c a₀) x w u v = third (straighten c a₀) x w v u := by
  have hf : ContDiffAt ℝ 3 (straighten c a₀) x := (straighten_analyticAt c a₀ x).contDiffAt
  rw [← second_fderiv hf, ← second_fderiv hf]
  have he : (fun y => second (straighten c a₀) y u v) =
      (fun y => second (straighten c a₀) y v u) :=
    funext (fun y => second_symm c a₀ y u v)
  rw [he]

theorem straighten_second_formula (c : Core) (m u v : Plane) :
    second (straighten c (m 0)) m u v =
      ![densityA c m * u 0*v 0 + densityB c m * (u 0*v 1+u 1*v 0),0] := by
  obtain ⟨h00,h01,h11⟩ := straighten_core_hessian_basis c m
  obtain ⟨ha,hb,_,_,_⟩ := density_jet_basis c m
  rw [ha] at h00
  rw [hb] at h01
  have h10 := (second_symm c (m 0) m (fluxAxis 1) (fluxAxis 0)).trans h01
  conv_lhs => rw [axis_decomposition u,axis_decomposition v]
  simp only [second,map_add,map_smul,add_apply,smul_apply]
  simp only [second] at h00 h01 h10 h11
  rw [h00,h01,h10,h11]
  ext i
  fin_cases i <;> simp [smul_eq_mul] <;> ring

theorem straighten_third_formula (c : Core) (m w u v : Plane) :
    third (straighten c (m 0)) m w u v =
      ![densityAA c m * w 0*u 0*v 0 +
        densityAB c m * (w 0*u 0*v 1+w 0*u 1*v 0+w 1*u 0*v 0) +
        densityBB c m * (w 0*u 1*v 1+w 1*u 0*v 1+w 1*u 1*v 0),0] := by
  obtain ⟨h000,h001,h011,h111⟩ := straighten_core_cubic_basis c m
  obtain ⟨_,_,haa,hab,hbb⟩ := density_jet_basis c m
  rw [haa] at h000
  rw [hab] at h001
  rw [hbb] at h011
  have h010 := (third_swap_last c (m 0) m (fluxAxis 0) (fluxAxis 1) (fluxAxis 0)).trans h001
  have h100 := (third_swap_first c (m 0) m (fluxAxis 1) (fluxAxis 0) (fluxAxis 0)).trans h010
  have h101 := (third_swap_first c (m 0) m (fluxAxis 1) (fluxAxis 0) (fluxAxis 1)).trans h011
  have h110 := (third_swap_last c (m 0) m (fluxAxis 1) (fluxAxis 1) (fluxAxis 0)).trans h101
  conv_lhs => rw [axis_decomposition w,axis_decomposition u,axis_decomposition v]
  simp only [third,map_add,map_smul,add_apply,smul_apply]
  simp only [third] at h000 h001 h010 h011 h100 h101 h110 h111
  rw [h000,h001,h010,h011,h100,h101,h110,h111]
  ext i
  fin_cases i <;> simp [smul_eq_mul] <;> ring

end ABCFlow.KAM

