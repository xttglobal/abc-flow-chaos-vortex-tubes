/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMFluxPrimitiveJetBasis
import Mathlib.Analysis.Analytic.IteratedFDeriv

/-! Actual local planar tensors from their symmetric canonical basis values.
Only local analyticity is used, and no factorials enter derivative evaluation. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.PlaneTensor
open LocalJet
open scoped ContDiff

theorem axis_decomposition (v : Plane) : v=v 0 • fluxAxis 0+v 1 • fluxAxis 1 := by
  ext i
  fin_cases i <;> simp [fluxAxis]

theorem second_symm {f : Plane → Plane} {x : Plane} (ha : AnalyticAt ℝ f x) (u v : Plane) :
    second f x u v=second f x v u := by
  have h : ContDiffAt ℝ 2 f x := ha.contDiffAt
  exact (h.isSymmSndFDerivAt (by norm_num)).eq u v

theorem third_swap_first {f : Plane → Plane} {x : Plane} (ha : AnalyticAt ℝ f x) (u v w : Plane) :
    third f x u v w=third f x v u w := by
  have h : ContDiffAt ℝ ω f x := ha.contDiffAt
  have hp := h.iteratedFDeriv_comp_perm ![u,v,w] (Equiv.swap (0:Fin 3) 1)
  have hv : ![u,v,w] ∘ Equiv.swap (0:Fin 3) 1=![v,u,w] := by
    ext i
    fin_cases i <;> norm_num [Function.comp_def,Equiv.swap_apply_def]
  rw [hv] at hp
  simpa only [third_eq_iterated] using hp.symm

theorem third_swap_last {f : Plane → Plane} {x : Plane} (ha : AnalyticAt ℝ f x) (u v w : Plane) :
    third f x u v w=third f x u w v := by
  have h : ContDiffAt ℝ ω f x := ha.contDiffAt
  have hp := h.iteratedFDeriv_comp_perm ![u,v,w] (Equiv.swap (1:Fin 3) 2)
  have hv : ![u,v,w] ∘ Equiv.swap (1:Fin 3) 2=![u,w,v] := by
    funext i
    fin_cases i
    · change ![u,v,w] (Equiv.swap (1:Fin 3) 2 0)=u
      rw [Equiv.swap_apply_of_ne_of_ne (by decide) (by decide)]
      rfl
    · change ![u,v,w] (Equiv.swap (1:Fin 3) 2 1)=w
      rw [Equiv.swap_apply_left]
      rfl
    · change ![u,v,w] (Equiv.swap (1:Fin 3) 2 2)=v
      rw [Equiv.swap_apply_right]
      rfl
  rw [hv] at hp
  simpa only [third_eq_iterated] using hp.symm

theorem second_evaluation {f : Plane → Plane} {x : Plane} (ha : AnalyticAt ℝ f x) (u v : Plane) :
    second f x u v=
      (u 0*v 0) • second f x (fluxAxis 0) (fluxAxis 0)+
      (u 0*v 1+u 1*v 0) • second f x (fluxAxis 0) (fluxAxis 1)+
      (u 1*v 1) • second f x (fluxAxis 1) (fluxAxis 1) := by
  have h10 := second_symm ha (fluxAxis 1) (fluxAxis 0)
  simp only [second] at h10
  conv_lhs => rw [axis_decomposition u,axis_decomposition v]
  simp only [second,map_add,map_smul,add_apply,smul_apply]
  rw [h10]
  ext i
  simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
  ring

theorem third_evaluation {f : Plane → Plane} {x : Plane} (ha : AnalyticAt ℝ f x) (u v w : Plane) :
    third f x u v w=
      (u 0*v 0*w 0) • third f x (fluxAxis 0) (fluxAxis 0) (fluxAxis 0)+
      (u 0*v 0*w 1+u 0*v 1*w 0+u 1*v 0*w 0) • third f x (fluxAxis 0) (fluxAxis 0) (fluxAxis 1)+
      (u 0*v 1*w 1+u 1*v 0*w 1+u 1*v 1*w 0) • third f x (fluxAxis 0) (fluxAxis 1) (fluxAxis 1)+
      (u 1*v 1*w 1) • third f x (fluxAxis 1) (fluxAxis 1) (fluxAxis 1) := by
  have h010 := third_swap_last ha (fluxAxis 0) (fluxAxis 1) (fluxAxis 0)
  have h100 := (third_swap_first ha (fluxAxis 1) (fluxAxis 0) (fluxAxis 0)).trans h010
  have h101 := third_swap_first ha (fluxAxis 1) (fluxAxis 0) (fluxAxis 1)
  have h110 := (third_swap_last ha (fluxAxis 1) (fluxAxis 1) (fluxAxis 0)).trans h101
  simp only [third] at h010 h100 h101 h110
  conv_lhs => rw [axis_decomposition u,axis_decomposition v,axis_decomposition w]
  simp only [third,map_add,map_smul,add_apply,smul_apply]
  rw [h010,h100,h101,h110]
  ext i
  simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
  ring

end ABCFlow.KAM.PlaneTensor

