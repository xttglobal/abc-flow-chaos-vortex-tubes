/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankARationalProjective
import Mathlib.Analysis.SpecialFunctions.Bernstein

/-! Executable integer polynomial arithmetic, with a real interpretation and
strict Bernstein positivity. The finite checker uses kernel integer arithmetic;
the untrusted producer supplies only coefficient lists. -/
set_option autoImplicit false
noncomputable section
open Set
open scoped BigOperators
namespace ABCFlow.IntegerPolynomialBarriers

abbrev Poly := List ℤ

def eval : Poly → ℝ → ℝ
  | [], _ => 0
  | a :: p, x => (a : ℝ) + x * eval p x

def add : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a+b) :: add p q

def scale (a : ℤ) (p : Poly) : Poly := p.map (a * ·)

def mul : Poly → Poly → Poly
  | [], _ => []
  | a :: p, q => add (scale a q) (0 :: mul p q)

def power (p : Poly) : ℕ → Poly
  | 0 => [1]
  | n+1 => mul p (power p n)

def derivative : Poly → Poly
  | [] => []
  | _ :: p => add p (0 :: derivative p)

@[simp] theorem eval_nil (x : ℝ) : eval [] x = 0 := rfl
@[simp] theorem eval_cons (a : ℤ) (p : Poly) (x : ℝ) :
    eval (a::p) x = a+x*eval p x := rfl

theorem eval_add (p q : Poly) (x : ℝ) : eval (add p q) x = eval p x+eval q x := by
  induction p generalizing q with
  | nil => simp [add]
  | cons a p ih =>
    cases q with
    | nil => simp [add]
    | cons b q => simp [add,ih,Int.cast_add]; ring

theorem eval_scale (a : ℤ) (p : Poly) (x : ℝ) : eval (scale a p) x = a*eval p x := by
  induction p with
  | nil => simp [scale]
  | cons b p ih =>
    change ((a*b:ℤ):ℝ)+x*eval (scale a p) x = (a:ℝ)*((b:ℝ)+x*eval p x)
    rw [ih,Int.cast_mul]
    ring

theorem eval_mul (p q : Poly) (x : ℝ) : eval (mul p q) x = eval p x*eval q x := by
  induction p with
  | nil => simp [mul]
  | cons a p ih => rw [mul,eval_add,eval_scale,eval_cons,ih,eval_cons]; simp; ring

theorem eval_power (p : Poly) (n : ℕ) (x : ℝ) : eval (power p n) x = (eval p x)^n := by
  induction n with
  | zero => simp [power]
  | succ n ih => rw [power,eval_mul,ih,pow_succ]; ring

theorem hasDerivAt_eval (p : Poly) (x : ℝ) :
    HasDerivAt (eval p) (eval (derivative p) x) x := by
  induction p with
  | nil => simpa [eval,derivative] using hasDerivAt_const x (0 : ℝ)
  | cons a p ih =>
    change HasDerivAt (fun z => (a:ℝ)+z*eval p z)
      (eval (add p (0::derivative p)) x) x
    rw [eval_add,eval_cons]
    convert! ((hasDerivAt_id x).mul ih).const_add (a:ℝ) using 1 <;>
      simp only [Int.cast_zero,zero_add,one_mul,id_eq,Pi.mul_apply]

def basis (n i : ℕ) : Poly :=
  scale (n.choose i) (mul (power [0,1] i) (power [1,-1] (n-i)))

theorem eval_basis (n i : ℕ) (x : ℝ) :
    eval (basis n i) x = (n.choose i : ℝ)*x^i*(1-x)^(n-i) := by
  simp [basis,eval_scale,eval_mul,eval_power,eval,Int.cast_natCast]
  ring

def bernsteinSum (n : ℕ) (b : Fin (n+1) → ℤ) : Poly :=
  ((List.finRange (n+1)).map (fun i => scale (b i) (basis n i))).foldr add []

def cachedSum (n : ℕ) (B : Fin (n+1) → Poly) (b : Fin (n+1) → ℤ) : Poly :=
  ((List.finRange (n+1)).map (fun i => scale (b i) (B i))).foldr add []

theorem cachedSum_eq (n : ℕ) (B : Fin (n+1) → Poly)
    (hB : ∀ i, B i = basis n i) (b : Fin (n+1) → ℤ) :
    cachedSum n B b = bernsteinSum n b := by
  unfold cachedSum bernsteinSum
  simp only [hB]

theorem eval_fold (ps : List Poly) (x : ℝ) :
    eval (ps.foldr add []) x = (ps.map (fun p => eval p x)).sum := by
  induction ps with
  | nil => rfl
  | cons p ps ih => simp [eval_add,ih]

theorem eval_bernsteinSum (n : ℕ) (b : Fin (n+1) → ℤ) (x : ℝ) :
    eval (bernsteinSum n b) x =
      ∑ i : Fin (n+1), (b i : ℝ)*(n.choose i : ℝ)*x^(i:ℕ)*(1-x)^(n-i) := by
  unfold bernsteinSum
  rw [eval_fold,List.map_map]
  simp only [List.finRange,List.map_ofFn,List.sum_ofFn,Function.comp_def]
  apply Finset.sum_congr rfl
  intro i hi
  rw [eval_scale,eval_basis]
  ring

theorem bernstein_positive (n : ℕ) (b : Fin (n+1) → ℤ)
    (hb : ∀ i, 0 < b i) {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) :
    0 < eval (bernsteinSum n b) x := by
  let z : Set.Icc (0:ℝ) 1 := ⟨x,hx⟩
  have hn (i : Fin (n+1)) : 0 ≤ bernstein n i z := bernstein_nonneg
  have he : eval (bernsteinSum n b) x =
      ∑ i : Fin (n+1), (b i : ℝ)*bernstein n i z := by
    rw [eval_bernsteinSum]
    apply Finset.sum_congr rfl
    intro i hi
    rw [bernstein_apply]
    dsimp [z]
    ring
  have hh : (1:ℝ) ≤ eval (bernsteinSum n b) x := by
    rw [he,← bernstein.probability n z]
    apply Finset.sum_le_sum
    intro i hi
    have hb' : (1:ℝ) ≤ b i := by exact_mod_cast hb i
    simpa only [one_mul] using mul_le_mul_of_nonneg_right hb' (hn i)
  linarith

/-- The only certificate premise is an executable integer-list identity and
positive integer coefficients. It proves a strict real inequality everywhere
on the closed unit interval, including both endpoints. -/
theorem positive_of_certificate (p : Poly) (n : ℕ) (b : Fin (n+1) → ℤ)
    (s : ℤ) (hs : 0 < s) (hb : ∀ i, 0 < b i)
    (he : scale s p = bernsteinSum n b) {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) :
    0 < eval p x := by
  have hh := bernstein_positive n b hb hx
  rw [← he,eval_scale] at hh
  have hs' : (0:ℝ) < s := by exact_mod_cast hs
  nlinarith

theorem positive_of_cached_certificate (p : Poly) (n : ℕ)
    (B : Fin (n+1) → Poly) (hB : ∀ i, B i = basis n i)
    (b : Fin (n+1) → ℤ) (s : ℤ) (hs : 0 < s) (hb : ∀ i, 0 < b i)
    (he : scale s p = cachedSum n B b) {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) :
    0 < eval p x := by
  apply positive_of_certificate p n b s hs hb _ hx
  rw [he,cachedSum_eq n B hB]

def stepResidual (A H T S : ℤ) (p : Poly) : Poly :=
  let X : Poly := [A,H]
  let X2 := mul X X
  let B := add [T*T] X2
  let C := add (add [T*T] (scale (2*T) X)) (scale (-1) X2)
  let E := add (add [T*T] (scale (-2*T) X)) (scale (-1) X2)
  let D := mul (mul X (add [T] X)) B
  add (scale S (mul D (derivative p)))
    (scale (-H*T) (add (add (scale (2*S*S) B) (scale (-S) (mul C p)))
      (scale (-1) (mul E (mul p p)))))

def pieceValue (A H T S : ℤ) (p : Poly) (x : ℝ) : ℝ :=
  eval p (((T:ℝ)*x-A)/H)/S

def pieceDerivative (A H T S : ℤ) (p : Poly) (x : ℝ) : ℝ :=
  (T:ℝ)*eval (derivative p) (((T:ℝ)*x-A)/H)/((H:ℝ)*S)

theorem piece_hasDerivAt (A H T S : ℤ) (p : Poly) (x : ℝ) :
    HasDerivAt (pieceValue A H T S p) (pieceDerivative A H T S p x) x := by
  have h := ((hasDerivAt_eval p (((T:ℝ)*x-A)/H)).comp x
    (((hasDerivAt_id x).const_mul (T:ℝ)).sub_const (A:ℝ) |>.div_const (H:ℝ))).div_const (S:ℝ)
  convert! h using 1 <;>
    simp only [pieceValue,pieceDerivative,Function.comp_def,id_eq,mul_one,div_div] <;> ring

theorem stepResidual_eq (A H T S : ℤ) (p : Poly) (u : ℝ)
    (hH : H ≠ 0) (hT : T ≠ 0) (hS : S ≠ 0) :
    eval (stepResidual A H T S p) u = (H:ℝ)*(T:ℝ)^3*(S:ℝ)^2 *
      BankARationalProjective.residual (((A:ℝ)+(H:ℝ)*u)/T)
        (eval p u/S) ((T:ℝ)*eval (derivative p) u/((H:ℝ)*S)) := by
  have hh : (H:ℝ) ≠ 0 := by exact_mod_cast hH
  have ht : (T:ℝ) ≠ 0 := by exact_mod_cast hT
  have hs : (S:ℝ) ≠ 0 := by exact_mod_cast hS
  simp only [stepResidual,eval_add,eval_scale,eval_mul,eval_cons,eval_nil,
    Int.cast_mul,Int.cast_ofNat,Int.cast_neg,Int.cast_one]
  unfold BankARationalProjective.residual BankARationalProjective.numerator
  field_simp
  <;> ring

theorem residual_sign (A H T S σ : ℤ) (p : Poly)
    (hH : 0 < H) (hT : 0 < T) (hS : 0 < S)
    (hp : ∀ u ∈ Icc (0:ℝ) 1, 0 < eval (scale σ (stepResidual A H T S p)) u)
    {x : ℝ} (hx : x ∈ Icc ((A:ℝ)/T) (((A:ℝ)+H)/T)) :
    0 < (σ:ℝ)*BankARationalProjective.residual x (pieceValue A H T S p x)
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
  change 0 < (σ:ℝ)*BankARationalProjective.residual x (eval p u/S)
    ((T:ℝ)*eval (derivative p) u/((H:ℝ)*S))
  have hf : 0 < (H:ℝ)*(T:ℝ)^3*(S:ℝ)^2 := by positivity
  nlinarith

open BankARationalProjective BankA

def angleField (x ψ : ℝ) : ℝ := projectiveField (spatial x) ψ/(rate*x*(1+x))

theorem spatial_derivative_gap {x : ℝ} (hx : 0 < x) (y dy : ℝ) :
    dy/(1+y^2) - angleField x (Real.arctan y) =
      residual x y dy/(x*(1+x)*(1+x^2)*(1+y^2)) := by
  rw [angleField,projective_atan]
  have hr : rate ≠ 0 := ne_of_gt rate_pos
  have h1 : 1+x ≠ 0 := by positivity
  have h2 : 1+x^2 ≠ 0 := by positivity
  have h3 : 1+y^2 ≠ 0 := by positivity
  unfold BankARationalProjective.residual numerator
  field_simp
  <;> ring

theorem spatial_upper {ψ R dR : ℝ → ℝ} {a b : ℝ} (ha : 0 < a)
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
  have hp := div_pos (hres x hx)
    (by positivity : 0 < x*(1+x)*(1+x^2)*(1+(R x)^2))
  rw [← spatial_derivative_gap hx'] at hp
  linarith

theorem spatial_lower {ψ R dR : ℝ → ℝ} {a b : ℝ} (ha : 0 < a)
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
    have hp := div_neg_of_neg_of_pos (hres x hx)
      (by positivity : 0 < x*(1+x)*(1+x^2)*(1+(R x)^2))
    rw [← spatial_derivative_gap hx'] at hp
    linarith
  intro x hx
  exact neg_le_neg_iff.mp (hn x hx)

end ABCFlow.IntegerPolynomialBarriers
