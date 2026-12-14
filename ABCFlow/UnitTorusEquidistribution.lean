/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.UnitTorusCharacters
import ABCFlow.OscillatoryTimeAverage
import ABCFlow.ContinuousOrbitAverage

/-! Every continuous observable at every initial point of the irrational
two-dimensional linear flow equidistributes in actual continuous time. -/
set_option autoImplicit false
noncomputable section
open Set Filter MeasureTheory
open scoped Topology
namespace ABCFlow.UnitTorusDynamics

theorem character_time_average {α h : ℝ} (hα : Irrational α) (hh : h ≠ 0)
    (x : PhaseSpace) (n : Fin 2 → ℤ) :
    Tendsto (fun t : ℝ => pathAverage (linearPath (velocity α h) x) t
      (UnitAddTorus.mFourier n)) atTop
      (𝓝 (∫ y, UnitAddTorus.mFourier n y ∂probability)) := by
  by_cases hn : n=0
  · subst n
    simpa [pathAverage,UnitAddTorus.mFourier_zero] using constant_time_average (1:ℂ)
  · rw [integral_character,if_neg hn]
    simpa only [pathAverage,character_linearPath] using
      phase_oscillatory_time_average_zero (UnitAddTorus.mFourier n x)
        (angularFrequency_ne_zero hα hh hn)

theorem equidistribution {α h : ℝ} (hα : Irrational α) (hh : h ≠ 0)
    (x : PhaseSpace) (f : C(PhaseSpace,ℂ)) :
    Tendsto (fun t : ℝ => t⁻¹ • ∫ s in (0:ℝ)..t, f (linearPath (velocity α h) x s))
      atTop (𝓝 (∫ y, f y ∂probability)) := by
  apply path_average_of_dense_span probability (linearPath (velocity α h) x)
    (continuous_linearPath (velocity α h) x) (range UnitAddTorus.mFourier)
    UnitAddTorus.span_mFourier_closure_eq_top
  rintro _ ⟨n,rfl⟩
  exact character_time_average hα hh x n

end ABCFlow.UnitTorusDynamics

