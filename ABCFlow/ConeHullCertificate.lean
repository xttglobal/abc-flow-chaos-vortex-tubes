/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RationalInterval

/-! Exact finite cone algebra for derivative hulls. Membership of the actual
ABC derivative in these hulls is a separate analytic/computational obligation.
The arithmetic proof does not import or trust CAPD. -/
set_option autoImplicit false
namespace ABCFlow.ConeHullCertificate
open RationalInterval

structure Box where
  a : RationalInterval
  b : RationalInterval
  c : RationalInterval
  d : RationalInterval

def sub (I J : RationalInterval) := add I (neg J)
def sq (I : RationalInterval) := mul I I

def first (D : Box) (ε : ℚ) := sub (sub (sq D.a) (sq D.c)) (point (1 + ε))
def traceBox (D : Box) := sub (sub (add (sq D.a) (sq D.b)) (sq D.c)) (sq D.d)
def determinantBox (D : Box) :=
  sub (sub (sub (sub (add (sq D.a) (sq D.d)) (sq D.b)) (sq D.c)) (point 1))
    (sq (sub (mul D.a D.d) (mul D.b D.c)))
def shiftedDeterminant (D : Box) (ε : ℚ) :=
  add (sub (determinantBox D) (mul (point ε) (traceBox D))) (point (ε ^ 2))

def Check (D : Box) (ε : ℚ) : Prop := 0 < (first D ε).lo ∧ 0 ≤ (shiftedDeterminant D ε).lo
instance (D : Box) (ε : ℚ) : Decidable (Check D ε) := inferInstanceAs (Decidable (_ ∧ _))

theorem sub_mem {I J : RationalInterval} {x y : ℝ} (hx : x ∈ I) (hy : y ∈ J) :
    x - y ∈ sub I J := by
  simpa only [sub, sub_eq_add_neg] using add_mem hx (neg_mem hy)

theorem sq_mem {I : RationalInterval} {x : ℝ} (hx : x ∈ I) : x ^ 2 ∈ sq I := by
  simpa only [sq, pow_two] using mul_mem hx hx

theorem first_mem {D : Box} {a c : ℝ} (ha : a ∈ D.a) (hc : c ∈ D.c) (ε : ℚ) :
    a ^ 2 - c ^ 2 - 1 - (ε : ℝ) ∈ first D ε := by
  unfold first
  convert sub_mem (sub_mem (sq_mem ha) (sq_mem hc)) (mem_point (1 + ε)) using 1 <;>
    push_cast <;> ring

theorem trace_mem {D : Box} {a b c d : ℝ}
    (ha : a ∈ D.a) (hb : b ∈ D.b) (hc : c ∈ D.c) (hd : d ∈ D.d) :
    a ^ 2 + b ^ 2 - c ^ 2 - d ^ 2 ∈ traceBox D :=
  sub_mem (sub_mem (add_mem (sq_mem ha) (sq_mem hb)) (sq_mem hc)) (sq_mem hd)

theorem determinant_mem {D : Box} {a b c d : ℝ}
    (ha : a ∈ D.a) (hb : b ∈ D.b) (hc : c ∈ D.c) (hd : d ∈ D.d) :
    a ^ 2 + d ^ 2 - b ^ 2 - c ^ 2 - 1 - (a * d - b * c) ^ 2 ∈ determinantBox D := by
  exact sub_mem (sub_mem (sub_mem (sub_mem (add_mem (sq_mem ha) (sq_mem hd))
    (sq_mem hb)) (sq_mem hc)) (by simpa using mem_point 1))
      (sq_mem (sub_mem (mul_mem ha hd) (mul_mem hb hc)))

theorem shiftedDeterminant_mem {D : Box} {a b c d : ℝ}
    (ha : a ∈ D.a) (hb : b ∈ D.b) (hc : c ∈ D.c) (hd : d ∈ D.d) (ε : ℚ) :
    (a ^ 2 - c ^ 2 - 1 - (ε : ℝ)) * (b ^ 2 - d ^ 2 + 1 - (ε : ℝ)) -
      (a * b - c * d) ^ 2 ∈ shiftedDeterminant D ε := by
  have h := add_mem (sub_mem (determinant_mem ha hb hc hd)
    (mul_mem (mem_point ε) (trace_mem ha hb hc hd))) (mem_point (ε ^ 2))
  unfold shiftedDeterminant
  convert h using 1 <;> push_cast <;> ring

private theorem quadratic_nonneg {A B C : ℝ} (hA : 0 < A) (hD : 0 ≤ A * C - B ^ 2)
    (x y : ℝ) : 0 ≤ A * x ^ 2 + 2 * B * x * y + C * y ^ 2 := by
  have h := mul_nonneg hD (sq_nonneg y)
  have hs := sq_nonneg (A * x + B * y)
  have he : A * (A * x ^ 2 + 2 * B * x * y + C * y ^ 2) =
      (A * x + B * y) ^ 2 + (A * C - B ^ 2) * y ^ 2 := by ring
  have hmul : 0 ≤ A * (A * x ^ 2 + 2 * B * x * y + C * y ^ 2) := by linarith
  exact nonneg_of_mul_nonneg_right hmul hA

/-- A sound rational interval certificate for the uniform quadratic margin. -/
theorem sound {D : Box} {a b c d : ℝ} {ε : ℚ}
    (hcheck : Check D ε)
    (ha : a ∈ D.a) (hb : b ∈ D.b) (hc : c ∈ D.c) (hd : d ∈ D.d)
    (x y : ℝ) :
    (ε : ℝ) * (x ^ 2 + y ^ 2) ≤
      (a * x + b * y) ^ 2 - (c * x + d * y) ^ 2 - (x ^ 2 - y ^ 2) := by
  have hA : 0 < a ^ 2 - c ^ 2 - 1 - (ε : ℝ) :=
    lt_of_lt_of_le (by exact_mod_cast hcheck.1) (first_mem ha hc ε).1
  have hD : 0 ≤ (a ^ 2 - c ^ 2 - 1 - (ε : ℝ)) *
      (b ^ 2 - d ^ 2 + 1 - (ε : ℝ)) - (a * b - c * d) ^ 2 :=
    le_trans (by exact_mod_cast hcheck.2) (shiftedDeterminant_mem ha hb hc hd ε).1
  have h := quadratic_nonneg hA hD x y
  nlinarith only [h]

/-- The assembled derivative hulls of the nine legs, in frozen leg order.
These are data; this module proves their cone algebra only. -/
def recorded : Fin 9 → Box
  | 0 => ⟨⟨(2515060007604649 / 281474976710656 : ℚ), (5597468713490999 / 562949953421312 : ℚ)⟩, ⟨(72178688458797 / 281474976710656 : ℚ), (308292098787861 / 70368744177664 : ℚ)⟩, ⟨(-989906550321577 / 144115188075855872 : ℚ), (-563522497814863 / 288230376151711744 : ℚ)⟩, ⟨(862667603742827 / 9007199254740992 : ℚ), (4103478885589753 / 36028797018963968 : ℚ)⟩⟩
  | 1 => ⟨⟨(5406785897865513 / 562949953421312 : ℚ), (3008308063113297 / 281474976710656 : ℚ)⟩, ⟨(38765766056085 / 140737488355328 : ℚ), (5301815481456611 / 1125899906842624 : ℚ)⟩, ⟨(-989856973272259 / 144115188075855872 : ℚ), (-281713102940519 / 144115188075855872 : ℚ)⟩, ⟨(6901348778586869 / 72057594037927936 : ℚ), (2051740437537529 / 18014398509481984 : ℚ)⟩⟩
  | 2 => ⟨⟨(2712575289692297 / 281474976710656 : ℚ), (374828466721629 / 35184372088832 : ℚ)⟩, ⟨(13357680047403 / 35184372088832 : ℚ), (5579334568697787 / 1125899906842624 : ℚ)⟩, ⟨(-3595130984542249 / 576460752303423488 : ℚ), (-280671111339875 / 144115188075855872 : ℚ)⟩, ⟨(432851832016577 / 4503599627370496 : ℚ), (510943535967045 / 4503599627370496 : ℚ)⟩⟩
  | 3 => ⟨⟨(5433852596965797 / 562949953421312 : ℚ), (5987882076026573 / 562949953421312 : ℚ)⟩, ⟨(31058996381023 / 70368744177664 : ℚ), (5853235925889231 / 1125899906842624 : ℚ)⟩, ⟨(-838185243480071 / 144115188075855872 : ℚ), (-553520647283499 / 288230376151711744 : ℚ)⟩, ⟨(6864581882389239 / 72057594037927936 : ℚ), (8080580062175921 / 72057594037927936 : ℚ)⟩⟩
  | 4 => ⟨⟨(-6084842759369107 / 562949953421312 : ℚ), (-1335234616710535 / 140737488355328 : ℚ)⟩, ⟨(-1415153918214759 / 281474976710656 : ℚ), (129890194330259 / 562949953421312 : ℚ)⟩, ⟨(87919475322247 / 72057594037927936 : ℚ), (1915426529871407 / 288230376151711744 : ℚ)⟩, ⟨(-1857313072239303 / 18014398509481984 : ℚ), (-753411432045943 / 9007199254740992 : ℚ)⟩⟩
  | 5 => ⟨⟨(4979087179428761 / 1125899906842624 : ℚ), (5074501753165203 / 1125899906842624 : ℚ)⟩, ⟨(2398520548391589 / 18014398509481984 : ℚ), (1613657992171905 / 2251799813685248 : ℚ)⟩, ⟨(-5302921568337693 / 18014398509481984 : ℚ), (-5161281830775663 / 18014398509481984 : ℚ)⟩, ⟨(4828961446559537 / 72057594037927936 : ℚ), (4161981326233311 / 36028797018963968 : ℚ)⟩⟩
  | 6 => ⟨⟨(-1318062246147213 / 70368744177664 : ℚ), (-4776355123109891 / 281474976710656 : ℚ)⟩, ⟨(-6507566550842247 / 562949953421312 : ℚ), (-4913494935452955 / 1125899906842624 : ℚ)⟩, ⟨(3017233103612403 / 72057594037927936 : ℚ), (227435092041425 / 4503599627370496 : ℚ)⟩, ⟨(-1545141461493719 / 18014398509481984 : ℚ), (-3644483667421281 / 72057594037927936 : ℚ)⟩⟩
  | 7 => ⟨⟨(2609961140818961 / 281474976710656 : ℚ), (3070887438084895 / 281474976710656 : ℚ)⟩, ⟨(251732225748989 / 1125899906842624 : ℚ), (6139705656643367 / 1125899906842624 : ℚ)⟩, ⟨(-3347614242490475 / 288230376151711744 : ℚ), (-917564761116267 / 288230376151711744 : ℚ)⟩, ⟨(5762979304833741 / 72057594037927936 : ℚ), (3766766835540843 / 36028797018963968 : ℚ)⟩⟩
  | 8 => ⟨⟨(1332493960084555 / 140737488355328 : ℚ), (190290853395639 / 17592186044416 : ℚ)⟩, ⟨(19353838368815 / 140737488355328 : ℚ), (1313290754384783 / 281474976710656 : ℚ)⟩, ⟨(-4751517980909279 / 576460752303423488 : ℚ), (-7611919504799 / 4503599627370496 : ℚ)⟩, ⟨(6743584523613407 / 72057594037927936 : ℚ), (8188674792807515 / 72057594037927936 : ℚ)⟩⟩

set_option maxRecDepth 40000 in
set_option maxHeartbeats 4000000 in
theorem recorded_check (e : Fin 9) : Check (recorded e) (3 / 10) := by
  fin_cases e <;>
    norm_num [Check, recorded, first, shiftedDeterminant, determinantBox,
      traceBox, sub, sq, RationalInterval.add, RationalInterval.neg,
      RationalInterval.mul, RationalInterval.point]

theorem recorded_cone (e : Fin 9) {a b c d : ℝ}
    (ha : a ∈ (recorded e).a) (hb : b ∈ (recorded e).b)
    (hc : c ∈ (recorded e).c) (hd : d ∈ (recorded e).d) (x y : ℝ) :
    (3 / 10 : ℝ) * (x ^ 2 + y ^ 2) ≤
      (a * x + b * y) ^ 2 - (c * x + d * y) ^ 2 - (x ^ 2 - y ^ 2) := by
  simpa using sound (recorded_check e) ha hb hc hd x y


-- Invertibility is checked independently of the cone inequality.
set_option maxRecDepth 40000 in
set_option maxHeartbeats 4000000 in
theorem recorded_det_check (e : Fin 9) :
    (1 / 3 : ℚ) < (sub (mul (recorded e).a (recorded e).d)
      (mul (recorded e).b (recorded e).c)).lo := by
  fin_cases e <;>
    norm_num [recorded, sub, RationalInterval.mul, RationalInterval.add,
      RationalInterval.neg]

theorem recorded_det_gt (e : Fin 9) {a b c d : ℝ}
    (ha : a ∈ (recorded e).a) (hb : b ∈ (recorded e).b)
    (hc : c ∈ (recorded e).c) (hd : d ∈ (recorded e).d) :
    (1 / 3 : ℝ) < a * d - b * c := by
  have h : (((1 / 3 : ℚ) : ℝ)) <
      ((sub (mul (recorded e).a (recorded e).d)
        (mul (recorded e).b (recorded e).c)).lo : ℝ) :=
    Rat.cast_lt.mpr (recorded_det_check e)
  norm_num only [Rat.cast_div] at h
  exact h.trans_le (sub_mem (mul_mem ha hd) (mul_mem hb hc)).1

end ABCFlow.ConeHullCertificate


