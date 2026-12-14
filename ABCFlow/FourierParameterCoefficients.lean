/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CompactParameterIntegral
import ABCFlow.FourierActualSolver
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.ContDiff.Basic

/-! Actual Fourier coefficients vary analytically with a complex parameter.
All dominated-integral gates are discharged; the final consumer uses joint C1
regularity and the actual Frechet derivative of the original family. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

theorem fourierInputCoeff_hasDerivAt {f g : ℂ → ℂ → ℂ} {P : Set ℂ} {y : ℂ}
    (hP : IsOpen P) (hy : y∈P)
    (hf : ContinuousOn (fun p : ℂ×ℝ => f (p.2 : ℂ) p.1) (P×ˢSet.uIcc 0 (2*Real.pi)))
    (hg : ContinuousOn (fun p : ℂ×ℝ => g (p.2 : ℂ) p.1) (P×ˢSet.uIcc 0 (2*Real.pi)))
    (hd : ∀ η∈P, ∀ t∈Set.uIcc 0 (2*Real.pi),
      HasDerivAt (fun ξ => f (t : ℂ) ξ) (g (t : ℂ) η) η) (k : ℤ) :
    HasDerivAt (fun η => fourierInputCoeff (fun z => f z η) k)
      (fourierInputCoeff (fun z => g z y) k) y := by
  have hm : Continuous (fun p : ℂ×ℝ => mode (-k) (p.2 : ℂ)) :=
    (mode_differentiable (-k)).continuous.comp (Complex.continuous_ofReal.comp continuous_snd)
  have hh := ParameterIntegral.hasDerivAt_integral_of_joint_continuous hP hy
    (hf.mul hm.continuousOn) (hg.mul hm.continuousOn)
    (fun η hη t ht => (hd η hη t ht).mul_const (mode (-k) (t : ℂ)))
  simpa only [fourierInputCoeff,Complex.real_smul] using
    hh.const_mul (((1/(2*Real.pi) : ℝ) : ℂ))

theorem fourierInputCoeff_parameter_analytic {f g : ℂ → ℂ → ℂ} {P : Set ℂ}
    (hP : IsOpen P)
    (hf : ContinuousOn (fun p : ℂ×ℝ => f (p.2 : ℂ) p.1) (P×ˢSet.uIcc 0 (2*Real.pi)))
    (hg : ContinuousOn (fun p : ℂ×ℝ => g (p.2 : ℂ) p.1) (P×ˢSet.uIcc 0 (2*Real.pi)))
    (hd : ∀ η∈P, ∀ t∈Set.uIcc 0 (2*Real.pi),
      HasDerivAt (fun ξ => f (t : ℂ) ξ) (g (t : ℂ) η) η) (k : ℤ) :
    AnalyticOnNhd ℂ (fun η => fourierInputCoeff (fun z => f z η) k) P := by
  apply DifferentiableOn.analyticOnNhd _ hP
  intro y hy
  exact (fourierInputCoeff_hasDerivAt hP hy hf hg hd k).differentiableAt.differentiableWithinAt

def parameterPartial (f : (ℂ × ℂ) → ℂ) (p : ℂ × ℂ) : ℂ := fderiv ℂ f p (0,1)

theorem parameterPartial_hasDerivAt {f : (ℂ × ℂ) → ℂ} {r : ℝ} {P : Set ℂ}
    (hP : IsOpen P) (hf : ContDiffOn ℂ 1 f (strip r×ˢP))
    {z y : ℂ} (hz : z∈strip r) (hy : y∈P) :
    HasDerivAt (fun η => f (z,η)) (parameterPartial f (z,y)) y := by
  have hd : DifferentiableAt ℂ f (z,y) := (hf.differentiableOn_one).differentiableAt
    (((strip_open r).prod hP).mem_nhds ⟨hz,hy⟩)
  exact hd.hasFDerivAt.comp_hasDerivAt y ((hasDerivAt_const y z).prodMk (hasDerivAt_id y))

theorem actual_coefficient_parameter_analytic {f : (ℂ × ℂ) → ℂ} {r : ℝ} {P : Set ℂ}
    (hr : 0<r) (hP : IsOpen P) (hf : ContDiffOn ℂ 1 f (strip r×ˢP)) (k : ℤ) :
    AnalyticOnNhd ℂ (fun η => fourierInputCoeff (fun z => f (z,η)) k) P := by
  have hm : Continuous (fun p : ℂ×ℝ => ((p.2 : ℂ),p.1)) :=
    (Complex.continuous_ofReal.comp continuous_snd).prodMk continuous_fst
  have hmap : Set.MapsTo (fun p : ℂ×ℝ => ((p.2 : ℂ),p.1))
      (P×ˢSet.uIcc 0 (2*Real.pi)) (strip r×ˢP) := by
    intro p hp
    exact ⟨by simpa [strip] using hr,hp.1⟩
  have hpartial : ContinuousOn (parameterPartial f) (strip r×ˢP) :=
    (hf.continuousOn_fderiv_of_isOpen ((strip_open r).prod hP) le_rfl).clm_apply continuousOn_const
  exact fourierInputCoeff_parameter_analytic (g := fun z η => parameterPartial f (z,η)) hP
    (hf.continuousOn.comp hm.continuousOn hmap) (hpartial.comp hm.continuousOn hmap)
    (fun η hη t _ => parameterPartial_hasDerivAt (z := (t : ℂ)) (y := η)
      hP hf (by simpa [strip] using hr) hη) k

end ABCFlow.Cohomological

