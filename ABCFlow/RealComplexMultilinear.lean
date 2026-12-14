/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Normed.Module.Multilinear.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Complex.BigOperators
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.SplitIfs

/-! Explicit complexification of one real multilinear coefficient on the plane.
No symmetry or diagonal polarization premise is used. -/
set_option autoImplicit false
noncomputable section
open scoped BigOperators

namespace ABCFlow.RealComplexMultilinear

def basis (j : Fin 2) : ℂ := if j=0 then 1 else Complex.I

def coord (j : Fin 2) : (ℂ × ℂ) →L[ℂ] ℂ :=
  if j=0 then ContinuousLinearMap.fst ℂ ℂ ℂ else ContinuousLinearMap.snd ℂ ℂ ℂ

def realSlice (w : ℂ) : ℂ × ℂ := ((w.re : ℂ),(w.im : ℂ))

private def realCoord (w : ℂ) (j : Fin 2) : ℝ := if j=0 then w.re else w.im

private theorem basis_norm (j : Fin 2) : ‖basis j‖=1 := by
  unfold basis
  split_ifs <;> simp

private theorem coord_realSlice (j : Fin 2) (w : ℂ) :
    coord j (realSlice w)=(realCoord w j : ℂ) := by
  by_cases hj : j=0 <;> simp [coord, realSlice, realCoord, hj]

private theorem coord_norm_le (j : Fin 2) (V : ℂ × ℂ) : ‖coord j V‖ ≤ ‖V‖ := by
  by_cases hj : j=0
  · rw [coord, if_pos hj]
    exact norm_fst_le V
  · rw [coord, if_neg hj]
    exact norm_snd_le V

private theorem real_basis_expansion (w : ℂ) :
    (∑ j : Fin 2, realCoord w j • basis j)=w := by
  simp [Fin.sum_univ_two, realCoord, basis, Complex.real_smul, Complex.re_add_im]

def complexifyCoefficient {n : ℕ}
    (p : ContinuousMultilinearMap ℝ (fun _ : Fin n => ℂ) ℂ) :
    ContinuousMultilinearMap ℂ (fun _ : Fin n => ℂ × ℂ) ℂ :=
  ∑ e : Fin n → Fin 2,
    p (fun i => basis (e i)) •
      (ContinuousMultilinearMap.mkPiAlgebra ℂ (Fin n) ℂ).compContinuousLinearMap
        (fun i => coord (e i))

theorem complexifyCoefficient_apply {n : ℕ}
    (p : ContinuousMultilinearMap ℝ (fun _ : Fin n => ℂ) ℂ) (V : Fin n → ℂ × ℂ) :
    complexifyCoefficient p V=
      ∑ e : Fin n → Fin 2, p (fun i => basis (e i)) * ∏ i, coord (e i) (V i) := by
  simp [complexifyCoefficient, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    ContinuousMultilinearMap.mkPiAlgebra_apply]

theorem complexifyCoefficient_realSlice {n : ℕ}
    (p : ContinuousMultilinearMap ℝ (fun _ : Fin n => ℂ) ℂ) (v : Fin n → ℂ) :
    complexifyCoefficient p (fun i => realSlice (v i))=p v := by
  rw [complexifyCoefficient_apply]
  calc
    _ = ∑ e : Fin n → Fin 2,
        p (fun i => realCoord (v i) (e i) • basis (e i)) := by
      apply Finset.sum_congr rfl
      intro e _
      rw [p.map_smul_univ]
      simp only [coord_realSlice, Complex.real_smul, Complex.ofReal_prod]
      ring
    _ = p (fun i => ∑ j : Fin 2, realCoord (v i) j • basis j) :=
      (p.map_sum (fun i j => realCoord (v i) j • basis j)).symm
    _ = p v := by simp only [real_basis_expansion]

theorem complexifyCoefficient_norm_le {n : ℕ}
    (p : ContinuousMultilinearMap ℝ (fun _ : Fin n => ℂ) ℂ) :
    ‖complexifyCoefficient p‖ ≤ (2 : ℝ)^n*‖p‖ := by
  apply ContinuousMultilinearMap.opNorm_le_bound (by positivity)
  intro V
  rw [complexifyCoefficient_apply]
  calc
    _ ≤ ∑ e : Fin n → Fin 2,
        ‖p (fun i => basis (e i)) * ∏ i, coord (e i) (V i)‖ := norm_sum_le _ _
    _ ≤ ∑ _e : Fin n → Fin 2, ‖p‖ * ∏ i, ‖V i‖ := by
      apply Finset.sum_le_sum
      intro e _
      have hp : ‖p (fun i => basis (e i))‖ ≤ ‖p‖ := by
        simpa only [basis_norm, Finset.prod_const_one, mul_one] using
          p.le_opNorm (fun i => basis (e i))
      rw [norm_mul, norm_prod]
      exact mul_le_mul hp
        (Finset.prod_le_prod (fun i _ => norm_nonneg _) (fun i _ => coord_norm_le (e i) (V i)))
        (by positivity) (norm_nonneg p)
    _ = (2 : ℝ)^n*‖p‖ * ∏ i, ‖V i‖ := by
      simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fun, Fintype.card_fin,
        nsmul_eq_mul, Nat.cast_pow, Nat.cast_ofNat]
      ring

end ABCFlow.RealComplexMultilinear

