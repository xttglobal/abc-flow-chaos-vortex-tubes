/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAPolynomialTerminal

/-! Exact short-arc polynomial barriers on 0 < x < 1, with s = 2 atan x.
The equation is for the original real argument, not a presumed slope solution. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.BankAShortPolynomial
open IntegerPolynomialBarriers BankA

def spatial (x : ℝ) : ℝ := 2*Real.arctan x
def numerator (x y : ℝ) : ℝ :=
  2*(1+x^2)-(1-2*x-x^2)*y-(1+2*x-x^2)*y^2
def residual (x y dy : ℝ) : ℝ := x*(1-x)*(1+x^2)*dy-numerator x y
def angleField (x ψ : ℝ) : ℝ := projectiveField (spatial x) ψ/(rate*x*(1-x))

theorem projective_atan (x y : ℝ) :
    projectiveField (spatial x) (Real.arctan y) =
      rate*numerator x y/((1+x^2)*(1+y^2)) := by
  have he : BankARationalProjective.spatial (-x) = spatial x+2*Real.pi := by
    simp only [BankARationalProjective.spatial,spatial,Real.arctan_neg]
    ring
  have hp : projectiveField (BankARationalProjective.spatial (-x)) (Real.arctan y) =
      projectiveField (spatial x) (Real.arctan y) := by
    rw [he]
    have hs : spatial x+2*Real.pi+Real.pi/4 = (spatial x+Real.pi/4)+2*Real.pi := by ring
    simp only [projectiveField,hs,Real.sin_add_two_pi,Real.cos_add_two_pi]
  rw [← hp,BankARationalProjective.projective_atan]
  congr 1 <;> simp only [BankARationalProjective.numerator,numerator,neg_sq] <;> ring

theorem derivative_gap {x : ℝ} (hx : 0 < x) (hx1 : x < 1) (y dy : ℝ) :
    dy/(1+y^2)-angleField x (Real.arctan y) =
      residual x y dy/(x*(1-x)*(1+x^2)*(1+y^2)) := by
  rw [angleField,projective_atan]
  have hr : rate ≠ 0 := ne_of_gt rate_pos
  have h1 : 1-x ≠ 0 := ne_of_gt (sub_pos.mpr hx1)
  have h2 : 1+x^2 ≠ 0 := by positivity
  have h3 : 1+y^2 ≠ 0 := by positivity
  unfold residual numerator
  field_simp
  <;> ring

def stepResidual (A H T S : ℤ) (p : Poly) : Poly :=
  let X : Poly := [A,H]
  let X2 := mul X X
  let B := add [T*T] X2
  let C := add (add [T*T] (scale (-2*T) X)) (scale (-1) X2)
  let E := add (add [T*T] (scale (2*T) X)) (scale (-1) X2)
  let D := mul (mul X (add [T] (scale (-1) X))) B
  add (scale S (mul D (derivative p)))
    (scale (-H*T) (add (add (scale (2*S*S) B) (scale (-S) (mul C p)))
      (scale (-1) (mul E (mul p p)))))

theorem stepResidual_eq (A H T S : ℤ) (p : Poly) (u : ℝ)
    (hH : H ≠ 0) (hT : T ≠ 0) (hS : S ≠ 0) :
    eval (stepResidual A H T S p) u = (H:ℝ)*(T:ℝ)^3*(S:ℝ)^2 *
      residual (((A:ℝ)+(H:ℝ)*u)/T)
        (eval p u/S) ((T:ℝ)*eval (derivative p) u/((H:ℝ)*S)) := by
  have hh : (H:ℝ) ≠ 0 := by exact_mod_cast hH
  have ht : (T:ℝ) ≠ 0 := by exact_mod_cast hT
  have hs : (S:ℝ) ≠ 0 := by exact_mod_cast hS
  simp only [stepResidual,eval_add,eval_scale,eval_mul,eval_cons,eval_nil,
    Int.cast_mul,Int.cast_ofNat,Int.cast_neg,Int.cast_one]
  unfold residual numerator
  field_simp
  <;> ring

theorem residual_sign (A H T S σ : ℤ) (p : Poly)
    (hH : 0 < H) (hT : 0 < T) (hS : 0 < S)
    (hp : ∀ u ∈ Icc (0:ℝ) 1, 0 < eval (scale σ (stepResidual A H T S p)) u)
    {x : ℝ} (hx : x ∈ Icc ((A:ℝ)/T) (((A:ℝ)+H)/T)) :
    0 < (σ:ℝ)*residual x (pieceValue A H T S p x)
      (pieceDerivative A H T S p x) := by
  have hh : (0:ℝ) < H := by exact_mod_cast hH
  have ht : (0:ℝ) < T := by exact_mod_cast hT
  have hs : (0:ℝ) < S := by exact_mod_cast hS
  let u := ((T:ℝ)*x-A)/H
  have hu : u ∈ Icc (0:ℝ) 1 := by
    constructor
    · exact div_nonneg (by nlinarith [(div_le_iff₀ ht).mp hx.1]) hh.le
    · apply (div_le_iff₀ hh).mpr
      nlinarith [(le_div_iff₀ ht).mp hx.2]
  have he : ((A:ℝ)+(H:ℝ)*u)/T = x := by dsimp [u]; field_simp; ring
  have hr := hp u hu
  rw [eval_scale,stepResidual_eq A H T S p u (ne_of_gt hH) (ne_of_gt hT) (ne_of_gt hS),he] at hr
  change 0 < (σ:ℝ)*residual x (eval p u/S)
    ((T:ℝ)*eval (derivative p) u/((H:ℝ)*S))
  have hf : 0 < (H:ℝ)*(T:ℝ)^3*(S:ℝ)^2 := by positivity
  nlinarith

theorem spatial_upper {ψ R dR : ℝ → ℝ} {a b : ℝ} (ha : 0 < a) (hb : b < 1)
    (hψ : ∀ x ∈ Icc a b, HasDerivAt ψ (angleField x (ψ x)) x)
    (hR : ∀ x, HasDerivAt R (dR x) x)
    (hres : ∀ x ∈ Ico a b, 0 < residual x (R x) (dR x))
    (hinit : ψ a ≤ Real.arctan (R a)) :
    ∀ x ∈ Icc a b, ψ x ≤ Real.arctan (R x) := by
  have hB (x : ℝ) : HasDerivAt (fun z => Real.arctan (R z))
      (dR x/(1+(R x)^2)) x := by convert (hR x).arctan using 1 <;> ring
  apply image_le_of_deriv_right_lt_deriv_boundary'
    (fun x hx => (hψ x hx).continuousAt.continuousWithinAt)
    (fun x hx => (hψ x ⟨hx.1,hx.2.le⟩).hasDerivWithinAt) hinit
    (fun x hx => (hB x).continuousAt.continuousWithinAt)
    (fun x hx => (hB x).hasDerivWithinAt)
  intro x hx he
  rw [he]
  have hx' : 0 < x := lt_of_lt_of_le ha hx.1
  have hx1 : x < 1 := hx.2.trans hb
  have hp := div_pos (hres x hx)
    (by positivity : 0 < x*(1-x)*(1+x^2)*(1+(R x)^2))
  rw [← derivative_gap hx' hx1] at hp
  linarith

theorem spatial_lower {ψ R dR : ℝ → ℝ} {a b : ℝ} (ha : 0 < a) (hb : b < 1)
    (hψ : ∀ x ∈ Icc a b, HasDerivAt ψ (angleField x (ψ x)) x)
    (hR : ∀ x, HasDerivAt R (dR x) x)
    (hres : ∀ x ∈ Ico a b, residual x (R x) (dR x) < 0)
    (hinit : Real.arctan (R a) ≤ ψ a) :
    ∀ x ∈ Icc a b, Real.arctan (R x) ≤ ψ x := by
  have hB (x : ℝ) : HasDerivAt (fun z => Real.arctan (R z))
      (dR x/(1+(R x)^2)) x := by convert (hR x).arctan using 1 <;> ring
  have hn : ∀ x ∈ Icc a b, -ψ x ≤ -Real.arctan (R x) := by
    apply image_le_of_deriv_right_lt_deriv_boundary'
      (f := fun x => -ψ x) (B := fun x => -Real.arctan (R x))
      (fun x hx => (hψ x hx).neg.continuousAt.continuousWithinAt)
      (fun x hx => (hψ x ⟨hx.1,hx.2.le⟩).neg.hasDerivWithinAt) (neg_le_neg hinit)
      (fun x hx => (hB x).neg.continuousAt.continuousWithinAt)
      (fun x hx => (hB x).neg.hasDerivWithinAt)
    intro x hx he
    have he' : ψ x = Real.arctan (R x) := neg_injective he
    rw [he']
    have hx' : 0 < x := lt_of_lt_of_le ha hx.1
    have hx1 : x < 1 := hx.2.trans hb
    have hp := div_neg_of_neg_of_pos (hres x hx)
      (by positivity : 0 < x*(1-x)*(1+x^2)*(1+(R x)^2))
    rw [← derivative_gap hx' hx1] at hp
    linarith
  intro x hx
  exact neg_le_neg_iff.mp (hn x hx)

def SolvesOn (ψ : ℝ → ℝ) (a b : ℝ) : Prop :=
  ∀ x ∈ Icc a b, HasDerivAt ψ (angleField x (ψ x)) x
abbrev Bounds := BankAPolynomialStep.Bounds
def Transport (a b l u L U : ℝ) : Prop :=
  ∀ ψ, SolvesOn ψ a b → Bounds ψ a l u → Bounds ψ b L U

theorem Transport.trans {a b c l u L U LL UU : ℝ} (hab : a ≤ b) (hbc : b ≤ c)
    (h₁ : Transport a b l u L U) (h₂ : Transport b c L U LL UU) :
    Transport a c l u LL UU := by
  intro ψ hψ h0
  apply h₂ ψ (fun x hx => hψ x ⟨hab.trans hx.1,hx.2⟩)
  exact h₁ ψ (fun x hx => hψ x ⟨hx.1,hx.2.trans hbc⟩) h0

theorem polynomial_interior (A H T S : ℤ) (p q : Poly)
    (hA : 0 < A) (hH : 0 < H) (hT : 0 < T) (hS : 0 < S) (hAT : A+H < T)
    (hp : ∀ u ∈ Icc (0:ℝ) 1, 0 < eval (scale (-1) (stepResidual A H T S p)) u)
    (hq : ∀ u ∈ Icc (0:ℝ) 1, 0 < eval (stepResidual A H T S q) u)
    {ψ : ℝ → ℝ} {l u : ℝ}
    (hψ : SolvesOn ψ ((A:ℝ)/T) (((A:ℝ)+H)/T))
    (hinit : Bounds ψ ((A:ℝ)/T) l u)
    (hl : pieceValue A H T S p ((A:ℝ)/T) ≤ l)
    (hu : u ≤ pieceValue A H T S q ((A:ℝ)/T)) :
    ∀ x ∈ Icc ((A:ℝ)/T) (((A:ℝ)+H)/T),
      Bounds ψ x (pieceValue A H T S p x) (pieceValue A H T S q x) := by
  have ha : (0:ℝ) < (A:ℝ)/T := div_pos (by exact_mod_cast hA) (by exact_mod_cast hT)
  have hb : ((A:ℝ)+H)/T < 1 := by
    apply (div_lt_iff₀ (by exact_mod_cast hT : (0:ℝ)<T)).mpr
    simpa using (show (A:ℝ)+H<T by exact_mod_cast hAT)
  have hlo := spatial_lower ha hb hψ (piece_hasDerivAt A H T S p)
    (fun x hx => by
      have hh := residual_sign A H T S (-1) p hH hT hS hp ⟨hx.1,hx.2.le⟩
      simpa only [Int.cast_neg,Int.cast_one,neg_one_mul,neg_pos] using hh)
    ((Real.arctan_strictMono.monotone hl).trans hinit.1)
  have hhi := spatial_upper ha hb hψ (piece_hasDerivAt A H T S q)
    (fun x hx => by
      have hh := residual_sign A H T S 1 q hH hT hS
        (fun v hv => by simpa only [eval_scale,Int.cast_one,one_mul] using hq v hv)
        ⟨hx.1,hx.2.le⟩
      simpa only [Int.cast_one,one_mul] using hh)
    (hinit.2.trans (Real.arctan_strictMono.monotone hu))
  exact fun x hx => ⟨hlo x hx,hhi x hx⟩

theorem polynomial_segment (A H T S : ℤ) (p q : Poly)
    (hA : 0 < A) (hH : 0 < H) (hT : 0 < T) (hS : 0 < S) (hAT : A+H < T)
    (hp : ∀ u ∈ Icc (0:ℝ) 1, 0 < eval (scale (-1) (stepResidual A H T S p)) u)
    (hq : ∀ u ∈ Icc (0:ℝ) 1, 0 < eval (stepResidual A H T S q) u)
    {l u L U : ℝ}
    (hl : pieceValue A H T S p ((A:ℝ)/T) ≤ l)
    (hu : u ≤ pieceValue A H T S q ((A:ℝ)/T))
    (hL : L ≤ pieceValue A H T S p (((A:ℝ)+H)/T))
    (hU : pieceValue A H T S q (((A:ℝ)+H)/T) ≤ U) :
    Transport ((A:ℝ)/T) (((A:ℝ)+H)/T) l u L U := by
  intro ψ hψ h0
  have hab : (A:ℝ)/T ≤ ((A:ℝ)+H)/T :=
    div_le_div_of_nonneg_right (by exact_mod_cast (le_add_of_nonneg_right hH.le))
      (by exact_mod_cast hT.le)
  have hh := polynomial_interior A H T S p q hA hH hT hS hAT hp hq hψ h0 hl hu
    _ ⟨hab,le_rfl⟩
  exact ⟨(Real.arctan_strictMono.monotone hL).trans hh.1,
    hh.2.trans (Real.arctan_strictMono.monotone hU)⟩

end ABCFlow.BankAShortPolynomial
