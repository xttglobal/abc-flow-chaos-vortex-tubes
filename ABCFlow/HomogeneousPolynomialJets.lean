/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CubicHomologicalAlgebra
import ABCFlow.ComplexRealTaylor
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas

/-! Actual real derivatives of the finite polynomial coordinate maps.
Restriction to real lines computes every diagonal derivative, including the
vanishing orders. No equality with a nonlinear return map is asserted here. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open LocalJet

theorem line_iterated {f : ℂ → ℂ} (n : ℕ) (hf : ContDiff ℝ n f) (w : ℂ) :
    iteratedFDeriv ℝ n f 0 (fun _ => w) =
      iteratedDeriv n (fun t : ℝ => f (t • w)) 0 := by
  have h := (ContinuousLinearMap.toSpanSingleton ℝ w).iteratedFDeriv_comp_right hf 0 le_rfl
  have he := congrArg (fun B => B (fun _ : Fin n => (1 : ℝ))) h
  simpa only [iteratedDeriv_eq_iteratedFDeriv, Function.comp_def,
    ContinuousMultilinearMap.compContinuousLinearMap_apply,
    ContinuousLinearMap.toSpanSingleton_apply, zero_smul, one_smul] using he.symm

theorem homogeneous_iterated {f : ℂ → ℂ} (d n : ℕ) (hf : ContDiff ℝ n f)
    (hh : ∀ (t : ℝ) (w : ℂ), f (t • w) = t^d • f w) (w : ℂ) :
    iteratedFDeriv ℝ n f 0 (fun _ => w) =
      if n=d then (d.factorial : ℝ) • f w else 0 := by
  rw [line_iterated n hf w]
  have he : (fun t : ℝ => f (t • w)) = (fun t : ℝ => t^d • f w) := funext fun t => hh t w
  rw [he, iteratedDeriv_smul_const (by fun_prop), iteratedDeriv_fun_pow_zero]
  split_ifs <;> simp_all

theorem quadraticPoly_contDiff (Q : Fin 3 → ℂ) (n : ℕ) : ContDiff ℝ n (quadraticPoly Q) := by
  have hs : ContDiff ℝ n (star : ℂ → ℂ) := Complex.conjCLE.contDiff
  unfold quadraticPoly
  fun_prop

theorem cubicPoly_contDiff (D : Fin 4 → ℂ) (n : ℕ) : ContDiff ℝ n (cubicPoly D) := by
  have hs : ContDiff ℝ n (star : ℂ → ℂ) := Complex.conjCLE.contDiff
  unfold cubicPoly
  fun_prop

theorem quadraticPoly_iterated (Q : Fin 3 → ℂ) (n : ℕ) (w : ℂ) :
    iteratedFDeriv ℝ n (quadraticPoly Q) 0 (fun _ => w) =
      if n=2 then 2*quadraticPoly Q w else 0 := by
  have hh : ∀ (t : ℝ) (v : ℂ), quadraticPoly Q (t • v)=t^2 • quadraticPoly Q v := by
    intro t v
    simp only [quadraticPoly,Complex.real_smul,star_mul,Complex.star_def,Complex.conj_ofReal,Complex.ofReal_pow]
    ring
  simpa [Complex.real_smul,Nat.factorial] using homogeneous_iterated 2 n (quadraticPoly_contDiff Q n) hh w

theorem cubicPoly_iterated (D : Fin 4 → ℂ) (n : ℕ) (w : ℂ) :
    iteratedFDeriv ℝ n (cubicPoly D) 0 (fun _ => w) =
      if n=3 then 6*cubicPoly D w else 0 := by
  have hh : ∀ (t : ℝ) (v : ℂ), cubicPoly D (t • v)=t^3 • cubicPoly D v := by
    intro t v
    simp only [cubicPoly,Complex.real_smul,star_mul,Complex.star_def,Complex.conj_ofReal,Complex.ofReal_pow]
    ring
  simpa [Complex.real_smul,Nat.factorial] using homogeneous_iterated 3 n (cubicPoly_contDiff D n) hh w

def polynomialMap (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) (w : ℂ) : ℂ :=
  z*w+quadraticPoly Q w+cubicPoly D w

theorem polynomialMap_contDiff (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) (n : ℕ) :
    ContDiff ℝ n (polynomialMap z Q D) :=
  ((contDiff_const.mul contDiff_id).add (quadraticPoly_contDiff Q n)).add (cubicPoly_contDiff D n)

theorem polynomialMap_iterated (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) (n : ℕ) (w : ℂ) :
    iteratedFDeriv ℝ n (polynomialMap z Q D) 0 (fun _ => w) =
      (if n=1 then z*w else 0)+(if n=2 then 2*quadraticPoly Q w else 0)+
        (if n=3 then 6*cubicPoly D w else 0) := by
  have hl : ContDiff ℝ n (fun v : ℂ => z*v) := by fun_prop
  have hh : ∀ (t : ℝ) (v : ℂ), z*(t • v)=t^1 • (z*v) := by
    intro t v
    simp only [Complex.real_smul,pow_one]
    ring
  have hlin := homogeneous_iterated 1 n hl hh w
  change iteratedFDeriv ℝ n ((fun v : ℂ => z*v)+quadraticPoly Q+cubicPoly D) 0 (fun _ => w)=_
  rw [iteratedFDeriv_add_apply (f := (fun v : ℂ => z*v)+quadraticPoly Q) (g := cubicPoly D)
    ((hl.add (quadraticPoly_contDiff Q n)).contDiffAt) ((cubicPoly_contDiff D n).contDiffAt),
    iteratedFDeriv_add_apply (f := fun v : ℂ => z*v) (g := quadraticPoly Q)
      hl.contDiffAt (quadraticPoly_contDiff Q n).contDiffAt]
  simp only [add_apply]
  rw [quadraticPoly_iterated,cubicPoly_iterated,hlin]
  simp

theorem polynomialMap_zero (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) :
    polynomialMap z Q D 0=0 := by simp [polynomialMap,quadraticPoly,cubicPoly]

theorem polynomialMap_first (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) (w : ℂ) :
    fderiv ℝ (polynomialMap z Q D) 0 w=z*w := by
  simpa [iteratedFDeriv_one_apply] using
    polynomialMap_iterated z Q D 1 w

theorem polynomialMap_second (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) (w : ℂ) :
    second (polynomialMap z Q D) 0 w w=2*quadraticPoly Q w := by
  have hv : (fun _ : Fin 2 => w)=![w,w] := by ext i; fin_cases i <;> rfl
  simpa [hv,← second_eq_iterated] using polynomialMap_iterated z Q D 2 w

theorem polynomialMap_third (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) (w : ℂ) :
    third (polynomialMap z Q D) 0 w w w=6*cubicPoly D w := by
  have hv : (fun _ : Fin 3 => w)=![w,w,w] := by ext i; fin_cases i <;> rfl
  simpa [hv,← third_eq_iterated] using polynomialMap_iterated z Q D 3 w

end ABCFlow.NormalForm

