/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMNormalizedAreaReturn
import Mathlib.Analysis.Analytic.IteratedFDeriv

/-! Actual real Taylor terms of a locally analytic complex-valued germ.
Complex coordinates are two real directions. Local symmetry, diagonal
expansion, factorial normalization and convergence are proved explicitly. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.ComplexRealTaylor
open LocalJet
open scoped ContDiff ENNReal

theorem second_symm {f : ℂ → ℂ} {x : ℂ} (ha : AnalyticAt ℝ f x) (u v : ℂ) :
    second f x u v=second f x v u := by
  have h : ContDiffAt ℝ 2 f x := ha.contDiffAt
  exact (h.isSymmSndFDerivAt (by norm_num)).eq u v

theorem third_swap_first {f : ℂ → ℂ} {x : ℂ} (ha : AnalyticAt ℝ f x) (u v w : ℂ) :
    third f x u v w=third f x v u w := by
  have h : ContDiffAt ℝ ω f x := ha.contDiffAt
  have hp := h.iteratedFDeriv_comp_perm ![u,v,w] (Equiv.swap (0 : Fin 3) 1)
  have hv : ![u,v,w] ∘ Equiv.swap (0 : Fin 3) 1 = ![v,u,w] := by
    ext i
    fin_cases i <;> norm_num [Function.comp_def,Equiv.swap_apply_def]
  rw [hv] at hp
  simpa only [third_eq_iterated] using hp.symm

theorem third_swap_last {f : ℂ → ℂ} {x : ℂ} (ha : AnalyticAt ℝ f x) (u v w : ℂ) :
    third f x u v w=third f x u w v := by
  have h : ContDiffAt ℝ ω f x := ha.contDiffAt
  have hp := h.iteratedFDeriv_comp_perm ![u,v,w] (Equiv.swap (1 : Fin 3) 2)
  have hv : ![u,v,w] ∘ Equiv.swap (1 : Fin 3) 2 = ![u,w,v] := by
    ext i
    fin_cases i
    · change ![u,v,w] (Equiv.swap (1 : Fin 3) 2 0)=u
      rw [Equiv.swap_apply_of_ne_of_ne (by decide) (by decide)]
      rfl
    · change ![u,v,w] (Equiv.swap (1 : Fin 3) 2 1)=w
      rw [Equiv.swap_apply_left]
      rfl
    · change ![u,v,w] (Equiv.swap (1 : Fin 3) 2 2)=v
      rw [Equiv.swap_apply_right]
      rfl
  rw [hv] at hp
  simpa only [third_eq_iterated] using hp.symm

private theorem basis_decomposition (w : ℂ) : w=w.re • (1 : ℂ)+w.im • Complex.I := by
  apply Complex.ext <;> simp

theorem second_diagonal {f : ℂ → ℂ} {x : ℂ} (ha : AnalyticAt ℝ f x) (w : ℂ) :
    second f x w w = (w.re : ℂ)^2*second f x 1 1 +
      2*(w.re : ℂ)*(w.im : ℂ)*second f x 1 Complex.I +
      (w.im : ℂ)^2*second f x Complex.I Complex.I := by
  have h10 := second_symm ha Complex.I 1
  simp only [second] at h10
  conv_lhs => rw [basis_decomposition w]
  simp only [second,map_add,map_smul,add_apply,smul_apply]
  rw [h10]
  simp only [Complex.real_smul]
  ring

theorem third_diagonal {f : ℂ → ℂ} {x : ℂ} (ha : AnalyticAt ℝ f x) (w : ℂ) :
    third f x w w w = (w.re : ℂ)^3*third f x 1 1 1 +
      3*(w.re : ℂ)^2*(w.im : ℂ)*third f x 1 1 Complex.I +
      3*(w.re : ℂ)*(w.im : ℂ)^2*third f x 1 Complex.I Complex.I +
      (w.im : ℂ)^3*third f x Complex.I Complex.I Complex.I := by
  have h010 := third_swap_last ha 1 Complex.I 1
  have h100 := (third_swap_first ha Complex.I 1 1).trans h010
  have h101 := third_swap_first ha Complex.I 1 Complex.I
  have h110 := (third_swap_last ha Complex.I Complex.I 1).trans h101
  simp only [third] at h010 h100 h101 h110
  conv_lhs => rw [basis_decomposition w]
  simp only [third,map_add,map_smul,add_apply,smul_apply]
  rw [h010,h100,h101,h110]
  simp only [Complex.real_smul]
  ring

def term (f : ℂ → ℂ) (x : ℂ) (n : ℕ) (w : ℂ) : ℂ :=
  iteratedFDeriv ℝ n f x (fun _ => w)/(n.factorial : ℂ)

theorem term_eq_series {f : ℂ → ℂ} {x : ℂ} {p : FormalMultilinearSeries ℝ ℂ ℂ}
    (hp : HasFPowerSeriesAt f p x) (n : ℕ) (w : ℂ) :
    term f x n w=p n (fun _ => w) := by
  obtain ⟨r,hr⟩ := hp
  have hn : (n.factorial : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero n)
  rw [term,← hr.factorial_smul w n,nsmul_eq_mul]
  field_simp

theorem hasSum_terms {f : ℂ → ℂ} {x : ℂ} (ha : AnalyticAt ℝ f x) :
    ∃ r : ℝ≥0∞, 0<r ∧ ∀ w ∈ Metric.eball (0 : ℂ) r,
      HasSum (fun n => term f x n w) (f (x+w)) := by
  obtain ⟨p,r,hr⟩ := ha
  refine ⟨r,hr.r_pos,?_⟩
  intro w hw
  have he : (fun n => term f x n w) = (fun n => p n (fun _ => w)) :=
    funext fun n => term_eq_series ⟨r,hr⟩ n w
  rw [he]
  exact hr.hasSum hw

theorem term_two (f : ℂ → ℂ) (x w : ℂ) : term f x 2 w=second f x w w/2 := by
  rw [term,second_eq_iterated]
  have hv : (fun _ : Fin 2 => w)=![w,w] := by ext i; fin_cases i <;> rfl
  rw [hv]
  norm_num
theorem term_three (f : ℂ → ℂ) (x w : ℂ) : term f x 3 w=third f x w w w/6 := by
  rw [term,third_eq_iterated]
  have hv : (fun _ : Fin 3 => w)=![w,w,w] := by ext i; fin_cases i <;> rfl
  rw [hv]
  norm_num

end ABCFlow.ComplexRealTaylor

