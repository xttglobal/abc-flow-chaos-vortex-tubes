/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMFluxPrimitiveJetBasis

/-! Vector-valued fixed-anchor straightening jets, obtained by differentiating
the actual coordinate projections. The second output coordinate is linear;
all of its Hessian and cubic entries are exactly zero. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM
open LocalJet

theorem straighten_second_coordinates (c : Core) (a₀ : ℝ) (x u v : Plane) :
    second (straighten c a₀) x u v = ![second (integralPrimitive c a₀) x u v,0] := by
  have hf : ContDiffAt ℝ 2 (straighten c a₀) x := (straighten_analyticAt c a₀ x).contDiffAt
  ext i
  fin_cases i
  · have h := congrArg (fun A => A ![u,v])
      ((ContinuousLinearMap.proj 0 : Plane →L[ℝ] ℝ).iteratedFDeriv_comp_left hf le_rfl)
    change iteratedFDeriv ℝ 2 (integralPrimitive c a₀) x ![u,v] =
      (iteratedFDeriv ℝ 2 (straighten c a₀) x ![u,v]) 0 at h
    change second (straighten c a₀) x u v 0 = second (integralPrimitive c a₀) x u v
    rw [← second_eq_iterated, ← second_eq_iterated] at h
    exact h.symm
  · have h := congrArg (fun A => A ![u,v])
      ((ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ).iteratedFDeriv_comp_left hf le_rfl)
    change iteratedFDeriv ℝ 2 (ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ) x ![u,v] =
      (iteratedFDeriv ℝ 2 (straighten c a₀) x ![u,v]) 1 at h
    rw [← second_eq_iterated, ← second_eq_iterated] at h
    have hz : second (ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ) x u v = 0 := by
      have hD : fderiv ℝ (ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ) =
          fun _ => (ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ) :=
        funext (fun y => (ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ).fderiv)
      rw [second, hD]
      simp
    rw [hz] at h
    exact h.symm

theorem straighten_third_coordinates (c : Core) (a₀ : ℝ) (x w u v : Plane) :
    third (straighten c a₀) x w u v = ![third (integralPrimitive c a₀) x w u v,0] := by
  have hf : ContDiffAt ℝ 3 (straighten c a₀) x := (straighten_analyticAt c a₀ x).contDiffAt
  ext i
  fin_cases i
  · have h := congrArg (fun A => A ![w,u,v])
      ((ContinuousLinearMap.proj 0 : Plane →L[ℝ] ℝ).iteratedFDeriv_comp_left hf le_rfl)
    change iteratedFDeriv ℝ 3 (integralPrimitive c a₀) x ![w,u,v] =
      (iteratedFDeriv ℝ 3 (straighten c a₀) x ![w,u,v]) 0 at h
    change third (straighten c a₀) x w u v 0 = third (integralPrimitive c a₀) x w u v
    rw [← third_eq_iterated, ← third_eq_iterated] at h
    exact h.symm
  · have h := congrArg (fun A => A ![w,u,v])
      ((ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ).iteratedFDeriv_comp_left hf le_rfl)
    change iteratedFDeriv ℝ 3 (ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ) x ![w,u,v] =
      (iteratedFDeriv ℝ 3 (straighten c a₀) x ![w,u,v]) 1 at h
    rw [← third_eq_iterated, ← third_eq_iterated] at h
    have hz : third (ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ) x w u v = 0 := by
      have hD : fderiv ℝ (ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ) =
          fun _ => (ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ) :=
        funext (fun y => (ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ).fderiv)
      rw [third, hD]
      simp
    rw [hz] at h
    exact h.symm

theorem straighten_core_hessian_basis (c : Core) (m : Plane) :
    second (straighten c (m 0)) m (fluxAxis 0) (fluxAxis 0) =
      ![fderiv ℝ (density c) m (fluxAxis 0),0] ∧
    second (straighten c (m 0)) m (fluxAxis 0) (fluxAxis 1) =
      ![fderiv ℝ (density c) m (fluxAxis 1),0] ∧
    second (straighten c (m 0)) m (fluxAxis 1) (fluxAxis 1) = 0 := by
  obtain ⟨h00,h01,h11⟩ := integralPrimitive_core_hessian_basis c m
  simp only [straighten_second_coordinates, h00,h01,h11]
  exact ⟨True.intro,True.intro,by ext i; fin_cases i <;> rfl⟩

theorem straighten_core_cubic_basis (c : Core) (m : Plane) :
    third (straighten c (m 0)) m (fluxAxis 0) (fluxAxis 0) (fluxAxis 0) =
      ![second (density c) m (fluxAxis 0) (fluxAxis 0),0] ∧
    third (straighten c (m 0)) m (fluxAxis 0) (fluxAxis 0) (fluxAxis 1) =
      ![second (density c) m (fluxAxis 0) (fluxAxis 1),0] ∧
    third (straighten c (m 0)) m (fluxAxis 0) (fluxAxis 1) (fluxAxis 1) =
      ![second (density c) m (fluxAxis 1) (fluxAxis 1),0] ∧
    third (straighten c (m 0)) m (fluxAxis 1) (fluxAxis 1) (fluxAxis 1) = 0 := by
  obtain ⟨h000,h001,h011,h111⟩ := integralPrimitive_core_cubic_basis c m
  simp only [straighten_third_coordinates, h000,h001,h011,h111]
  exact ⟨True.intro,True.intro,True.intro,by ext i; fin_cases i <;> rfl⟩

end ABCFlow.KAM

