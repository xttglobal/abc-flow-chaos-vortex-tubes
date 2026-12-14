/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Operator.Prod

/-! Actual complex derivatives on a pair: scalar slice derivatives determine
the joint derivative, giving row-sum operator bounds in the product max norm. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.PairDerivative

theorem fderiv_apply_eq_partials {f : (ℂ × ℂ) → ℂ} {p : ℂ × ℂ}
    (hf : DifferentiableAt ℂ f p) (h : ℂ × ℂ) :
    fderiv ℂ f p h = deriv (fun z => f (z,p.2)) p.1*h.1+
      deriv (fun y => f (p.1,y)) p.2*h.2 := by
  have hx : deriv (fun z => f (z,p.2)) p.1=fderiv ℂ f p (1,0) :=
    (hf.hasFDerivAt.comp_hasDerivAt p.1
      ((hasDerivAt_id p.1).prodMk (hasDerivAt_const p.1 p.2))).deriv
  have hy : deriv (fun y => f (p.1,y)) p.2=fderiv ℂ f p (0,1) :=
    (hf.hasFDerivAt.comp_hasDerivAt p.2
      ((hasDerivAt_const p.2 p.1).prodMk (hasDerivAt_id p.2))).deriv
  have hv : h=h.1 • ((1,0) : ℂ × ℂ)+h.2 • ((0,1) : ℂ × ℂ) := by
    ext <;> simp
  calc
    _ = fderiv ℂ f p (h.1 • ((1,0) : ℂ × ℂ)+h.2 • ((0,1) : ℂ × ℂ)) := congrArg _ hv
    _ = h.1*fderiv ℂ f p (1,0)+h.2*fderiv ℂ f p (0,1) := by
      rw [map_add,map_smul,map_smul]; rfl
    _ = _ := by rw [← hx,← hy]; simp only [mul_comm]

theorem norm_fderiv_le_partials {f : (ℂ × ℂ) → ℂ} {p : ℂ × ℂ} {A B : ℝ}
    (hf : DifferentiableAt ℂ f p)
    (hx : ‖deriv (fun z => f (z,p.2)) p.1‖≤A)
    (hy : ‖deriv (fun y => f (p.1,y)) p.2‖≤B) : ‖fderiv ℂ f p‖≤A+B := by
  have hA := (norm_nonneg _).trans hx
  have hB := (norm_nonneg _).trans hy
  apply ContinuousLinearMap.opNorm_le_bound _ (add_nonneg hA hB)
  intro h
  rw [fderiv_apply_eq_partials hf]
  calc
    _ ≤ ‖deriv (fun z => f (z,p.2)) p.1*h.1‖+
        ‖deriv (fun y => f (p.1,y)) p.2*h.2‖ := norm_add_le _ _
    _ = ‖deriv (fun z => f (z,p.2)) p.1‖*‖h.1‖+
        ‖deriv (fun y => f (p.1,y)) p.2‖*‖h.2‖ := by rw [norm_mul,norm_mul]
    _ ≤ A*‖h‖+B*‖h‖ := add_le_add
      (mul_le_mul hx (norm_fst_le h) (norm_nonneg _) hA)
      (mul_le_mul hy (norm_snd_le h) (norm_nonneg _) hB)
    _ = _ := (add_mul A B ‖h‖).symm

theorem norm_pair_fderiv_le {f g : (ℂ × ℂ) → ℂ} {p : ℂ × ℂ} {Ax Ay Bx By : ℝ}
    (hf : DifferentiableAt ℂ f p) (hg : DifferentiableAt ℂ g p)
    (hfx : ‖deriv (fun z => f (z,p.2)) p.1‖≤Ax)
    (hfy : ‖deriv (fun y => f (p.1,y)) p.2‖≤Ay)
    (hgx : ‖deriv (fun z => g (z,p.2)) p.1‖≤Bx)
    (hgy : ‖deriv (fun y => g (p.1,y)) p.2‖≤By) :
    ‖fderiv ℂ (fun q => (f q,g q)) p‖≤max (Ax+Ay) (Bx+By) := by
  rw [hf.fderiv_prodMk hg,ContinuousLinearMap.opNorm_prod,Prod.norm_def]
  exact max_le_max (norm_fderiv_le_partials hf hfx hfy) (norm_fderiv_le_partials hg hgx hgy)

end ABCFlow.PairDerivative

