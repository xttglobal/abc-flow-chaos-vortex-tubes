/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.IntegerPolynomialBarriers

/-! Composition of exact polynomial angle barriers, retaining the same
real-angle solution, and an integer modulus for uniform final-section bounds. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.BankAPolynomialStep
open IntegerPolynomialBarriers BankARationalProjective

def SolvesOn (ψ : ℝ → ℝ) (a b : ℝ) : Prop :=
  ∀ x ∈ Icc a b, HasDerivAt ψ (angleField x (ψ x)) x

def Bounds (ψ : ℝ → ℝ) (x l u : ℝ) : Prop :=
  Real.arctan l ≤ ψ x ∧ ψ x ≤ Real.arctan u

def Transport (a b l u L U : ℝ) : Prop :=
  ∀ ψ, SolvesOn ψ a b → Bounds ψ a l u → Bounds ψ b L U

theorem Transport.trans {a b c l u L U LL UU : ℝ} (hab : a ≤ b) (hbc : b ≤ c)
    (h₁ : Transport a b l u L U) (h₂ : Transport b c L U LL UU) :
    Transport a c l u LL UU := by
  intro ψ hψ h0
  apply h₂ ψ (fun x hx => hψ x ⟨hab.trans hx.1,hx.2⟩)
  exact h₁ ψ (fun x hx => hψ x ⟨hx.1,hx.2.trans hbc⟩) h0

theorem polynomial_segment (A H T S : ℤ) (p q : Poly)
    (hA : 0 < A) (hH : 0 < H) (hT : 0 < T) (hS : 0 < S)
    (hp : ∀ u ∈ Icc (0:ℝ) 1, 0 < eval (scale (-1) (stepResidual A H T S p)) u)
    (hq : ∀ u ∈ Icc (0:ℝ) 1, 0 < eval (stepResidual A H T S q) u)
    {l u L U : ℝ}
    (hl : pieceValue A H T S p ((A:ℝ)/T) ≤ l)
    (hu : u ≤ pieceValue A H T S q ((A:ℝ)/T))
    (hL : L ≤ pieceValue A H T S p (((A:ℝ)+H)/T))
    (hU : pieceValue A H T S q (((A:ℝ)+H)/T) ≤ U) :
    Transport ((A:ℝ)/T) (((A:ℝ)+H)/T) l u L U := by
  intro ψ hψ h0
  have ha : (0:ℝ) < (A:ℝ)/T := div_pos (by exact_mod_cast hA) (by exact_mod_cast hT)
  have hab : (A:ℝ)/T ≤ ((A:ℝ)+H)/T :=
    div_le_div_of_nonneg_right (by exact_mod_cast (le_add_of_nonneg_right hH.le))
      (by exact_mod_cast hT.le)
  have hlo := spatial_lower ha hψ (piece_hasDerivAt A H T S p)
    (fun x hx => by
      have hh := residual_sign A H T S (-1) p hH hT hS hp ⟨hx.1,hx.2.le⟩
      simpa only [Int.cast_neg,Int.cast_one,neg_one_mul,neg_pos] using hh)
    ((Real.arctan_strictMono.monotone hl).trans h0.1)
  have hhi := spatial_upper ha hψ (piece_hasDerivAt A H T S q)
    (fun x hx => by
      have hh := residual_sign A H T S 1 q hH hT hS
        (fun v hv => by simpa only [eval_scale,Int.cast_one,one_mul] using hq v hv)
        ⟨hx.1,hx.2.le⟩
      simpa only [Int.cast_one,one_mul] using hh)
    (h0.2.trans (Real.arctan_strictMono.monotone hu))
  exact ⟨(Real.arctan_strictMono.monotone hL).trans (hlo _ ⟨hab,le_rfl⟩),
    (hhi _ ⟨hab,le_rfl⟩).trans (Real.arctan_strictMono.monotone hU)⟩

def mass (p : Poly) : ℤ := (p.map abs).sum

def modulus : Poly → ℤ
  | [] => 0
  | _ :: p => mass p + modulus p

theorem mass_nonneg (p : Poly) : 0 ≤ mass p := by
  induction p with
  | nil => simp [mass]
  | cons a p ih => simpa [mass] using add_nonneg (abs_nonneg a) ih

theorem modulus_nonneg (p : Poly) : 0 ≤ modulus p := by
  induction p with
  | nil => rfl
  | cons a p ih => exact add_nonneg (mass_nonneg p) ih

theorem abs_eval_le_mass (p : Poly) {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) :
    |eval p x| ≤ (mass p : ℝ) := by
  induction p with
  | nil => simp [mass]
  | cons a p ih =>
    have hm : (0:ℝ) ≤ mass p := by exact_mod_cast mass_nonneg p
    calc
      |eval (a::p) x| ≤ |(a:ℝ)| + |x*eval p x| := abs_add_le _ _
      _ = |(a:ℝ)| + x*|eval p x| := by rw [abs_mul,abs_of_nonneg hx.1]
      _ ≤ |(a:ℝ)| + (mass p : ℝ) := by
        apply add_le_add le_rfl
        exact (mul_le_mul_of_nonneg_left ih hx.1).trans
          (by simpa using mul_le_mul_of_nonneg_right hx.2 hm)
      _ = (mass (a::p) : ℝ) := by simp [mass,Int.cast_add,Int.cast_abs]

theorem abs_eval_sub_one (p : Poly) {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) :
    |eval p x-eval p 1| ≤ (1-x)*(modulus p : ℝ) := by
  induction p with
  | nil => simp [modulus]
  | cons a p ih =>
    have hm : (0:ℝ) ≤ modulus p := by exact_mod_cast modulus_nonneg p
    have hmass := abs_eval_le_mass p (x := 1) ⟨by norm_num,le_rfl⟩
    have he : eval (a::p) x-eval (a::p) 1 =
        x*(eval p x-eval p 1)+(x-1)*eval p 1 := by simp only [eval_cons]; ring
    rw [he]
    calc
      |x*(eval p x-eval p 1)+(x-1)*eval p 1| ≤
          |x*(eval p x-eval p 1)|+|(x-1)*eval p 1| := abs_add_le _ _
      _ = x*|eval p x-eval p 1|+(1-x)*|eval p 1| := by
        rw [abs_mul,abs_mul,abs_of_nonneg hx.1,abs_of_nonpos (sub_nonpos.mpr hx.2)]
        ring
      _ ≤ x*((1-x)*(modulus p:ℝ))+(1-x)*(mass p:ℝ) :=
        add_le_add (mul_le_mul_of_nonneg_left ih hx.1)
          (mul_le_mul_of_nonneg_left hmass (sub_nonneg.mpr hx.2))
      _ ≤ (1-x)*(modulus (a::p):ℝ) := by
        simp only [modulus,Int.cast_add]
        nlinarith [mul_nonneg (sq_nonneg (1-x)) hm]

end ABCFlow.BankAPolynomialStep
