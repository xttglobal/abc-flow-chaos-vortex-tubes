/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Fourier.AddCircleMulti
import Mathlib.NumberTheory.Real.Irrational

/-! Characters and explicit normalized Haar probability on the two-dimensional
unit torus. The velocity and angular frequency retain their literal factors. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory AddCircle
namespace ABCFlow.UnitTorusDynamics

abbrev PhaseSpace := UnitAddTorus (Fin 2)

def probability : Measure PhaseSpace :=
  Measure.pi (fun _ : Fin 2 => (AddCircle.haarAddCircle : Measure UnitAddCircle))

instance probability_isProbability : IsProbabilityMeasure probability :=
  inferInstanceAs (IsProbabilityMeasure
    (Measure.pi (fun _ : Fin 2 => (AddCircle.haarAddCircle : Measure UnitAddCircle))))

theorem fourier_point_add (k : ℤ) (x y : UnitAddCircle) :
    fourier k (x+y)=fourier k x*fourier k y := by
  simp only [fourier_apply,zsmul_add,toCircle_add,Circle.coe_mul]

theorem character_add (n : Fin 2 → ℤ) (x y : PhaseSpace) :
    UnitAddTorus.mFourier n (x+y)=UnitAddTorus.mFourier n x*UnitAddTorus.mFourier n y := by
  simp only [UnitAddTorus.mFourier,ContinuousMap.coe_mk,Pi.add_apply,
    fourier_point_add,Finset.prod_mul_distrib]

theorem integral_fourier (k : ℤ) :
    (∫ x : UnitAddCircle, fourier k x ∂AddCircle.haarAddCircle)=if k=0 then 1 else 0 := by
  have he := congrFun (fourierCoeff_fourier (T:=(1:ℝ)) k) 0
  by_cases hk : k=0
  · subst k
    simp
  · simpa [fourierCoeff,fourier_zero,hk,Ne.symm hk] using he

theorem integral_character (n : Fin 2 → ℤ) :
    (∫ x, UnitAddTorus.mFourier n x ∂probability)=if n=0 then 1 else 0 := by
  change (∫ x : PhaseSpace, ∏ j : Fin 2, fourier (n j) (x j) ∂
    Measure.pi (fun _ : Fin 2 => (haarAddCircle : Measure UnitAddCircle)))=_
  rw [integral_fintype_prod_eq_prod]
  simp_rw [integral_fourier]
  by_cases hn : n=0
  · simp [hn]
  · rw [if_neg hn]
    obtain ⟨j,hj⟩ := Function.ne_iff.mp hn
    apply Finset.prod_eq_zero (Finset.mem_univ j)
    exact if_neg hj

def linearPath (v : Fin 2 → ℝ) (x : PhaseSpace) (t : ℝ) : PhaseSpace :=
  fun j => x j+(t*v j : ℝ)

theorem continuous_linearPath (v : Fin 2 → ℝ) (x : PhaseSpace) :
    Continuous (linearPath v x) := by
  unfold linearPath
  fun_prop

def angularFrequency (n : Fin 2 → ℤ) (v : Fin 2 → ℝ) : ℝ :=
  2*Real.pi*((n 0:ℝ)*v 0+(n 1:ℝ)*v 1)

theorem character_linearPath (n : Fin 2 → ℤ) (v : Fin 2 → ℝ) (x : PhaseSpace) (t : ℝ) :
    UnitAddTorus.mFourier n (linearPath v x t)=UnitAddTorus.mFourier n x*
      Complex.exp ((Complex.I*(angularFrequency n v:ℂ))*(t:ℂ)) := by
  change UnitAddTorus.mFourier n (x+(fun j => ((t*v j : ℝ):UnitAddCircle)))=_
  rw [character_add]
  congr 1
  simp only [UnitAddTorus.mFourier,ContinuousMap.coe_mk,Fin.prod_univ_two,
    fourier_coe_apply,Complex.ofReal_one,div_one,← Complex.exp_add]
  congr 1
  simp only [angularFrequency,Complex.ofReal_mul,Complex.ofReal_add,
    Complex.ofReal_ofNat,Complex.ofReal_intCast]
  ring

def velocity (α h : ℝ) : Fin 2 → ℝ := ![α/h,1/h]

theorem irrational_linear_relation {α : ℝ} (hα : Irrational α) (a b : ℤ)
    (hab : a ≠ 0 ∨ b ≠ 0) : (a:ℝ)*α+(b:ℝ) ≠ 0 := by
  intro he
  by_cases ha : a=0
  · have hb := hab.resolve_left (not_not.mpr ha)
    apply (Int.cast_ne_zero.mpr hb : (b:ℝ) ≠ 0)
    simpa [ha] using he
  · apply hα.ne_rational (-b) a
    apply (eq_div_iff (show (a:ℝ) ≠ 0 from Int.cast_ne_zero.mpr ha)).mpr
    push_cast
    nlinarith [he]

theorem angularFrequency_ne_zero {α h : ℝ} (hα : Irrational α) (hh : h ≠ 0)
    {n : Fin 2 → ℤ} (hn : n ≠ 0) : angularFrequency n (velocity α h) ≠ 0 := by
  have hn' : n 0 ≠ 0 ∨ n 1 ≠ 0 := by
    by_cases h0 : n 0=0
    · right
      intro h1
      apply hn
      funext j
      fin_cases j <;> assumption
    · exact Or.inl h0
  have he : angularFrequency n (velocity α h)=
      (2*Real.pi)*((n 0:ℝ)*α+(n 1:ℝ))/h := by
    simp only [angularFrequency,velocity,Matrix.cons_val_zero,Matrix.cons_val_one,
      Matrix.cons_val_fin_one]
    ring
  rw [he]
  exact div_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) Real.pi_ne_zero)
    (irrational_linear_relation hα (n 0) (n 1) hn')) hh

end ABCFlow.UnitTorusDynamics

