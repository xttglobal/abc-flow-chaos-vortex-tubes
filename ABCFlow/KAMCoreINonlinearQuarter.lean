/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMQuarterReturn

/-! Exact nonlinear quarter reconstruction for the first core.

The map below is an actual ambient map, defined using the scaled ABC flow
and its two installed reversors. Its square identity holds at every ambient
point and every real time. No section-return or higher-jet premise is used.
-/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.CoreINonlinearQuarter

def reversorPair (x : Space) : Space :=
  quarterReversor false (quarterReversor true x)

/-- With `F = scaledFlow t`, this is literally `R₀ ∘ F⁻¹ ∘ R₁ ∘ F`. -/
def quarterMap (t : ℝ) (x : Space) : Space :=
  quarterReversor false
    (scaledFlow (-t) (quarterReversor true (scaledFlow t x)))

theorem quarterMap_definition (t : ℝ) :
    quarterMap t = quarterReversor false ∘ scaledFlow (-t) ∘
      quarterReversor true ∘ scaledFlow t := rfl

theorem reversorPair_square (x : Space) :
    reversorPair (reversorPair x) = x - scaledDeck (winding .i) := by
  ext i
  fin_cases i <;>
    simp [reversorPair, quarterReversor, scaledDeck, winding] <;> ring

theorem scaledFlow_reversorPair (t : ℝ) (x : Space) :
    scaledFlow t (reversorPair x) = reversorPair (scaledFlow t x) := by
  simp only [reversorPair, scaledFlow_quarterReversor, neg_neg]

theorem quarterMap_eq (t : ℝ) (x : Space) :
    quarterMap t x = reversorPair (scaledFlow (2*t) x) := by
  change quarterReversor false
      (scaledFlow (-t) (quarterReversor true (scaledFlow t x))) =
    quarterReversor false (quarterReversor true (scaledFlow (2*t) x))
  rw [scaledFlow_quarterReversor, neg_neg, ← scaledFlow_add]
  have ht : t + t = 2*t := by ring
  rw [ht]

theorem quarterMap_square (t : ℝ) (x : Space) :
    quarterMap t (quarterMap t x) =
      scaledFlow (4*t) x - scaledDeck (winding .i) := by
  calc
    quarterMap t (quarterMap t x) =
        reversorPair (scaledFlow (2*t)
          (reversorPair (scaledFlow (2*t) x))) := by
      rw [quarterMap_eq, quarterMap_eq]
    _ = reversorPair (reversorPair
        (scaledFlow (2*t) (scaledFlow (2*t) x))) := by
      rw [scaledFlow_reversorPair]
    _ = scaledFlow (2*t) (scaledFlow (2*t) x) -
        scaledDeck (winding .i) := reversorPair_square _
    _ = scaledFlow (4*t) x - scaledDeck (winding .i) := by
      rw [← scaledFlow_add]
      have ht : 2*t + 2*t = 4*t := by ring
      rw [ht]

theorem quarterMap_square_function (t : ℝ) :
    quarterMap t ∘ quarterMap t =
      fun x => scaledFlow (4*t) x - scaledDeck (winding .i) := by
  funext x
  exact quarterMap_square t x

/-- The same initial point and the same actual quarter hit fix this map. -/
theorem quarterMap_fixed (b t : ℝ)
    (hx : scaledFlow t (chart .i ![0, b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0, b]) 2 = 1/2) :
    quarterMap t (chart .i ![0, b]) = chart .i ![0, b] := by
  let p := chart .i ![0, b]
  have hp : quarterReversor false p = p := by
    ext i
    fin_cases i <;> simp [p, quarterReversor, chart_i] <;> norm_num
  have hq : quarterReversor true (scaledFlow t p) = scaledFlow t p := by
    have hx' : scaledFlow t p 0 = 0 := hx
    have hz' : scaledFlow t p 2 = 1/2 := hz
    ext i
    fin_cases i <;> simp [quarterReversor, hx', hz'] <;> norm_num
  change quarterReversor false
    (scaledFlow (-t) (quarterReversor true (scaledFlow t p))) = p
  rw [hq, ← scaledFlow_add, neg_add_cancel, scaledFlow_zero, hp]

end ABCFlow.KAM.CoreINonlinearQuarter

