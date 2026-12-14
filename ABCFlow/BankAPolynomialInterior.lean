/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAPolynomialStep

/-! Uniform bounds inside the last polynomial segment, so its exact algebraic
middle point need not be substituted for a rational endpoint. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.BankAPolynomialInterior
open IntegerPolynomialBarriers BankAPolynomialStep BankARationalProjective

def lowerValue (p : Poly) : ℤ := p.headD 0 - mass p.tail
def upperValue (p : Poly) : ℤ := p.headD 0 + mass p.tail

theorem eval_bounds (p : Poly) {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) :
    (lowerValue p : ℝ) ≤ eval p x ∧ eval p x ≤ (upperValue p : ℝ) := by
  cases p with
  | nil => simp [lowerValue,upperValue,eval,mass]
  | cons a p =>
    have hm : (0:ℝ) ≤ mass p := by exact_mod_cast mass_nonneg p
    have hp := abs_eval_le_mass p hx
    have hb : |x*eval p x| ≤ (mass p : ℝ) := by
      rw [abs_mul,abs_of_nonneg hx.1]
      exact (mul_le_mul_of_nonneg_left hp hx.1).trans
        (by simpa using mul_le_mul_of_nonneg_right hx.2 hm)
    have h := abs_le.mp hb
    simp only [lowerValue,upperValue,List.headD_cons,List.tail_cons,Int.cast_sub,
      Int.cast_add,eval_cons]
    constructor <;> linarith

theorem piece_bounds (A H T S : ℤ) (p : Poly)
    (hH : 0 < H) (hT : 0 < T) (hS : 0 < S)
    {x L U : ℝ} (hx : x ∈ Icc ((A:ℝ)/T) (((A:ℝ)+H)/T))
    (hL : L*(S:ℝ) ≤ (lowerValue p : ℝ))
    (hU : (upperValue p : ℝ) ≤ U*(S:ℝ)) :
    L ≤ pieceValue A H T S p x ∧ pieceValue A H T S p x ≤ U := by
  have hh : (0:ℝ) < H := by exact_mod_cast hH
  have ht : (0:ℝ) < T := by exact_mod_cast hT
  have hs : (0:ℝ) < S := by exact_mod_cast hS
  have hu : ((T:ℝ)*x-A)/H ∈ Icc (0:ℝ) 1 := by
    constructor
    · exact div_nonneg (by nlinarith [(div_le_iff₀ ht).mp hx.1]) hh.le
    · apply (div_le_iff₀ hh).mpr
      nlinarith [(le_div_iff₀ ht).mp hx.2]
  have hp := eval_bounds p hu
  exact ⟨(le_div_iff₀ hs).mpr (hL.trans hp.1),
    (div_le_iff₀ hs).mpr (hp.2.trans hU)⟩

theorem polynomial_interior (A H T S : ℤ) (p q : Poly)
    (hA : 0 < A) (hH : 0 < H) (hT : 0 < T) (hS : 0 < S)
    (hp : ∀ u ∈ Icc (0:ℝ) 1, 0 < eval (scale (-1) (stepResidual A H T S p)) u)
    (hq : ∀ u ∈ Icc (0:ℝ) 1, 0 < eval (stepResidual A H T S q) u)
    {ψ : ℝ → ℝ} {l u L U : ℝ}
    (hψ : SolvesOn ψ ((A:ℝ)/T) (((A:ℝ)+H)/T))
    (hinit : Bounds ψ ((A:ℝ)/T) l u)
    (hl : pieceValue A H T S p ((A:ℝ)/T) ≤ l)
    (hu : u ≤ pieceValue A H T S q ((A:ℝ)/T))
    (hL : L*(S:ℝ) ≤ (lowerValue p : ℝ))
    (hU : (upperValue q : ℝ) ≤ U*(S:ℝ)) :
    ∀ x ∈ Icc ((A:ℝ)/T) (((A:ℝ)+H)/T), Bounds ψ x L U := by
  have ha : (0:ℝ) < (A:ℝ)/T := div_pos (by exact_mod_cast hA) (by exact_mod_cast hT)
  have hlo := spatial_lower ha hψ (piece_hasDerivAt A H T S p)
    (fun x hx => by
      have hh := residual_sign A H T S (-1) p hH hT hS hp ⟨hx.1,hx.2.le⟩
      simpa only [Int.cast_neg,Int.cast_one,neg_one_mul,neg_pos] using hh)
    ((Real.arctan_strictMono.monotone hl).trans hinit.1)
  have hhi := spatial_upper ha hψ (piece_hasDerivAt A H T S q)
    (fun x hx => by
      have hh := residual_sign A H T S 1 q hH hT hS
        (fun v hv => by simpa only [eval_scale,Int.cast_one,one_mul] using hq v hv)
        ⟨hx.1,hx.2.le⟩
      simpa only [Int.cast_one,one_mul] using hh)
    (hinit.2.trans (Real.arctan_strictMono.monotone hu))
  intro x hx
  have hs : (S:ℝ) ≠ 0 := by exact_mod_cast ne_of_gt hS
  have hp := piece_bounds A H T S p hH hT hS hx hL
    (U := (upperValue p : ℝ)/S) (by rw [div_mul_cancel₀ _ hs])
  have hq := piece_bounds A H T S q hH hT hS hx
    (L := (lowerValue q : ℝ)/S) (by rw [div_mul_cancel₀ _ hs]) hU
  exact ⟨(Real.arctan_strictMono.monotone hp.1).trans (hlo x hx),
    (hhi x hx).trans (Real.arctan_strictMono.monotone hq.2)⟩

end ABCFlow.BankAPolynomialInterior
