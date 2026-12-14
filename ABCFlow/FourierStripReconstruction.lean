/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierCircleReconstruction
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Convex.Topology

/-! Actual Fourier reconstruction throughout the full complex strip, using
the identity principle after real-interval reconstruction. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

theorem strip_preconnected (r : ℝ) : IsPreconnected (strip r) := by
  have he : strip r=Complex.imLm ⁻¹' Set.Ioo (-r) r := by
    ext z
    change |z.im|<r ↔ -r<z.im ∧ z.im<r
    exact abs_lt
  rw [he]
  exact ((convex_Ioo (-r) r).linear_preimage Complex.imLm).isPreconnected

theorem strip_eqOn_of_real_interval {F G : ℂ → ℂ} {r : ℝ} (hr : 0<r)
    (hf : AnalyticOnNhd ℂ F (strip r)) (hg : AnalyticOnNhd ℂ G (strip r))
    (he : ∀ x∈Set.Ioc 0 (2*Real.pi), F (x : ℂ)=G (x : ℂ)) :
    Set.EqOn F G (strip r) := by
  apply hf.eqOn_of_preconnected_of_mem_closure hg (strip_preconnected r)
    (show (Real.pi : ℂ)∈strip r by simpa [strip] using hr)
  have hm : Complex.ofReal '' Set.Ioo Real.pi (2*Real.pi)⊆
      {z | F z=G z}\{(Real.pi : ℂ)} := by
    rintro _ ⟨x,hx,rfl⟩
    refine ⟨he x ⟨lt_trans Real.pi_pos hx.1,hx.2.le⟩,?_⟩
    simp only [Set.mem_singleton_iff]
    intro h
    exact (ne_of_gt hx.1) (Complex.ofReal_injective h)
  have hpi : Real.pi∈closure (Set.Ioo Real.pi (2*Real.pi)) := by
    rw [closure_Ioo (by linarith [Real.pi_pos] : Real.pi≠2*Real.pi)]
    exact ⟨le_rfl,by linarith [Real.pi_pos]⟩
  exact closure_mono hm (mem_closure_image Complex.continuous_ofReal.continuousAt hpi)

theorem input_series_eq {f : ℂ → ℂ} {r K : ℝ} (hr : 0<r)
    (hf : DifferentiableOn ℂ f (strip r))
    (hp : ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ))=f z)
    (hbound : ∀ z∈strip r, ‖f z‖≤K) :
    Set.EqOn (series (fourierInputCoeff f)) f (strip r) := by
  have hK : 0≤K := (norm_nonneg (f 0)).trans (hbound 0 (by simpa [strip] using hr))
  apply strip_eqOn_of_real_interval hr
  · intro z hz
    exact input_series_analyticAt hK (fourierInputCoeff_decay hr hf hp hbound) hz
  · intro z hz
    exact hf.analyticAt ((strip_open r).mem_nhds hz)
  · intro x hx
    exact input_series_eq_real hr hf hp hbound hx

end ABCFlow.Cohomological

