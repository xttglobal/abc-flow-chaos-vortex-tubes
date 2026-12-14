/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.UnitTorusCharacters

/-! Invariance and character integrals for the full real linear flow.
No assertion about the potentially resonant time-one transformation. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory MeasureTheory.Measure
namespace ABCFlow.UnitTorusDynamics

instance probability_isAddRightInvariant : IsAddRightInvariant probability :=
  inferInstanceAs (IsAddRightInvariant
    (Measure.pi (fun _ : Fin 2 => (AddCircle.haarAddCircle : Measure UnitAddCircle))))

theorem probability_preserving (v : Fin 2 → ℝ) (t : ℝ) :
    MeasurePreserving (fun x => linearPath v x t) probability probability := by
  exact measurePreserving_add_right probability (fun j => ((t*v j:ℝ):UnitAddCircle))

theorem character_negating_time (n : Fin 2 → ℤ) (v : Fin 2 → ℝ)
    (hβ : angularFrequency n v ≠ 0) (x : PhaseSpace) :
    UnitAddTorus.mFourier n (linearPath v x (Real.pi/angularFrequency n v))=
      -UnitAddTorus.mFourier n x := by
  rw [character_linearPath]
  have hb : (angularFrequency n v:ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hβ
  have he : (Complex.I*(angularFrequency n v:ℂ))*
      ((Real.pi/angularFrequency n v:ℝ):ℂ)=(Real.pi:ℂ)*Complex.I := by
    push_cast
    field_simp [hb]
  rw [he,Complex.exp_pi_mul_I,mul_neg_one]

theorem invariant_integral_character {α h : ℝ} (hα : Irrational α) (hh : h ≠ 0)
    (ν : Measure PhaseSpace) [IsProbabilityMeasure ν]
    (hInv : ∀ t : ℝ, MeasurePreserving (fun x => linearPath (velocity α h) x t) ν ν)
    (n : Fin 2 → ℤ) :
    (∫ x, UnitAddTorus.mFourier n x ∂ν)=if n=0 then 1 else 0 := by
  by_cases hn : n=0
  · simp [hn,UnitAddTorus.mFourier_zero]
  rw [if_neg hn]
  have hβ := angularFrequency_ne_zero hα hh hn
  let t : ℝ := Real.pi/angularFrequency n (velocity α h)
  have he := (hInv t).integral_comp
    (Homeomorph.addRight (fun j => ((t*velocity α h j:ℝ):UnitAddCircle))).measurableEmbedding
    (UnitAddTorus.mFourier n)
  have hneg : ∀ x : PhaseSpace,
      UnitAddTorus.mFourier n (linearPath (velocity α h) x t)=-UnitAddTorus.mFourier n x :=
    character_negating_time n (velocity α h) hβ
  simp_rw [hneg,integral_neg] at he
  exact CharZero.neg_eq_self_iff.mp he

end ABCFlow.UnitTorusDynamics

