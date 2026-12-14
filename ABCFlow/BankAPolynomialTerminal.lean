/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAPolynomialInterior

/-! Tight interior bounds from the endpoint and an integer polynomial modulus.
This consumes the existing certified segment; no numerical integration occurs. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.BankAPolynomialTerminal
open IntegerPolynomialBarriers BankAPolynomialStep BankARationalProjective

theorem piece_terminal_bounds (A H T S : ℤ) (p : Poly)
    (hH : 0 < H) (hT : 0 < T) (hS : 0 < S)
    {x δ L U : ℝ} (hx : x ∈ Icc ((A:ℝ)/T) (((A:ℝ)+H)/T))
    (hδ : 1-((T:ℝ)*x-A)/H ≤ δ)
    (hL : L*(S:ℝ) ≤ eval p 1-δ*(modulus p:ℝ))
    (hU : eval p 1+δ*(modulus p:ℝ) ≤ U*(S:ℝ)) :
    L ≤ pieceValue A H T S p x ∧ pieceValue A H T S p x ≤ U := by
  have hh : (0:ℝ) < H := by exact_mod_cast hH
  have ht : (0:ℝ) < T := by exact_mod_cast hT
  have hs : (0:ℝ) < S := by exact_mod_cast hS
  have hu : ((T:ℝ)*x-A)/H ∈ Icc (0:ℝ) 1 := by
    constructor
    · exact div_nonneg (by nlinarith [(div_le_iff₀ ht).mp hx.1]) hh.le
    · apply (div_le_iff₀ hh).mpr
      nlinarith [(le_div_iff₀ ht).mp hx.2]
  have hm : (0:ℝ) ≤ modulus p := by exact_mod_cast modulus_nonneg p
  have hp := abs_le.mp ((abs_eval_sub_one p hu).trans
    (mul_le_mul_of_nonneg_right hδ hm))
  constructor
  · apply (le_div_iff₀ hs).mpr
    linarith [hp.1]
  · apply (div_le_iff₀ hs).mpr
    linarith [hp.2]

theorem polynomial_terminal (A H T S : ℤ) (p q : Poly)
    (hA : 0 < A) (hH : 0 < H) (hT : 0 < T) (hS : 0 < S)
    (hp : ∀ u ∈ Icc (0:ℝ) 1, 0 < eval (scale (-1) (stepResidual A H T S p)) u)
    (hq : ∀ u ∈ Icc (0:ℝ) 1, 0 < eval (stepResidual A H T S q) u)
    {ψ : ℝ → ℝ} {l u L U δ x : ℝ}
    (hψ : SolvesOn ψ ((A:ℝ)/T) (((A:ℝ)+H)/T))
    (hinit : Bounds ψ ((A:ℝ)/T) l u)
    (hl : pieceValue A H T S p ((A:ℝ)/T) ≤ l)
    (hu : u ≤ pieceValue A H T S q ((A:ℝ)/T))
    (hx : x ∈ Icc ((A:ℝ)/T) (((A:ℝ)+H)/T))
    (hδ : 1-((T:ℝ)*x-A)/H ≤ δ)
    (hL : L*(S:ℝ) ≤ eval p 1-δ*(modulus p:ℝ))
    (hU : eval q 1+δ*(modulus q:ℝ) ≤ U*(S:ℝ)) : Bounds ψ x L U := by
  have ha : (0:ℝ) < (A:ℝ)/T := div_pos (by exact_mod_cast hA) (by exact_mod_cast hT)
  have hlo := spatial_lower ha hψ (piece_hasDerivAt A H T S p)
    (fun z hz => by
      have hh := residual_sign A H T S (-1) p hH hT hS hp ⟨hz.1,hz.2.le⟩
      simpa only [Int.cast_neg,Int.cast_one,neg_one_mul,neg_pos] using hh)
    ((Real.arctan_strictMono.monotone hl).trans hinit.1)
  have hhi := spatial_upper ha hψ (piece_hasDerivAt A H T S q)
    (fun z hz => by
      have hh := residual_sign A H T S 1 q hH hT hS
        (fun v hv => by simpa only [eval_scale,Int.cast_one,one_mul] using hq v hv)
        ⟨hz.1,hz.2.le⟩
      simpa only [Int.cast_one,one_mul] using hh)
    (hinit.2.trans (Real.arctan_strictMono.monotone hu))
  have hs : (S:ℝ) ≠ 0 := by exact_mod_cast ne_of_gt hS
  have hb := piece_terminal_bounds A H T S p hH hT hS hx hδ hL
    (U := (eval p 1+δ*(modulus p:ℝ))/S) (by rw [div_mul_cancel₀ _ hs])
  have hc := piece_terminal_bounds A H T S q hH hT hS hx hδ
    (L := (eval q 1-δ*(modulus q:ℝ))/S) (by rw [div_mul_cancel₀ _ hs]) hU
  exact ⟨(Real.arctan_strictMono.monotone hb.1).trans (hlo x hx),
    (hhi x hx).trans (Real.arctan_strictMono.monotone hc.2)⟩

end ABCFlow.BankAPolynomialTerminal
