/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMFluxCoordinates

/-! Exact quarter-orbit closing reduction for the first KAM core.
No numerical shooting or existence premise is discharged here. Reversibility
reduces the required closing data to an actual x=0, z=1/2 section hit. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow

theorem scaledFlow_unique {f : ℝ → Space} (x : Space)
    (hf : ∀ t, HasDerivAt f (scaledField (f t)) t) (h0 : f 0 = x) :
    f = fun t => scaledFlow t x := by
  have h : (fun t => Real.pi • f t) = fun t => coverFlow t (Real.pi • x) := by
    apply coverFlow_unique
    · intro t
      simpa [scaledField, smul_smul, Real.pi_ne_zero] using!
        (hf t).const_smul Real.pi
    · rw [h0]
  funext t
  have ht := congrArg (fun y : Space => Real.pi⁻¹ • y) (congrFun h t)
  simpa [scaledFlow, smul_smul, Real.pi_ne_zero] using ht

namespace KAM

def quarterReversor (r : Bool) (x : Space) : Space :=
  if r then ![-x 0, x 1, 1 - x 2] else ![-1 - x 0, -x 1, x 2]

def quarterReverseVelocity (r : Bool) (v : Space) : Space :=
  if r then ![v 0, -v 1, v 2] else ![v 0, v 1, -v 2]

theorem quarterReversor_involutive (r : Bool) (x : Space) :
    quarterReversor r (quarterReversor r x) = x := by
  cases r <;> ext i <;> fin_cases i <;> simp [quarterReversor]

theorem scaledField_quarterReversor (r : Bool) (x : Space) :
    scaledField (quarterReversor r x) = quarterReverseVelocity r (scaledField x) := by
  cases r <;> ext i <;> fin_cases i <;>
    simp [quarterReversor, quarterReverseVelocity, scaledField, field,
      smul_eq_mul, mul_sub, mul_neg, Real.sin_sub, Real.cos_sub] <;> ring

theorem scaledFlow_quarterReversor (r : Bool) (t : ℝ) (x : Space) :
    scaledFlow t (quarterReversor r x) = quarterReversor r (scaledFlow (-t) x) := by
  have h : (fun s => quarterReversor r (scaledFlow (-s) x)) =
      fun s => scaledFlow s (quarterReversor r x) := by
    apply scaledFlow_unique
    · intro s
      rw [scaledField_quarterReversor]
      have hd : HasDerivAt (fun u => scaledFlow (-u) x)
          (-scaledField (scaledFlow (-s) x)) s := by
        have hneg : HasDerivAt (fun u : ℝ => -u) (-1) s := by
          simpa using! (hasDerivAt_id s).neg
        simpa only [Function.comp_def, neg_one_smul] using!
          (scaledFlow_hasDerivAt x (-s)).scomp s hneg
      apply hasDerivAt_pi.mpr
      intro i
      cases r
      · fin_cases i
        · simpa [quarterReversor, quarterReverseVelocity] using
            ((hasDerivAt_pi.mp hd) 0).const_sub (-1)
        · simpa [quarterReversor, quarterReverseVelocity] using!
            ((hasDerivAt_pi.mp hd) 1).neg
        · simpa [quarterReversor, quarterReverseVelocity] using (hasDerivAt_pi.mp hd) 2
      · fin_cases i
        · simpa [quarterReversor, quarterReverseVelocity] using!
            ((hasDerivAt_pi.mp hd) 0).neg
        · simpa [quarterReversor, quarterReverseVelocity] using (hasDerivAt_pi.mp hd) 1
        · simpa [quarterReversor, quarterReverseVelocity] using
            ((hasDerivAt_pi.mp hd) 2).const_sub 1
    · simp [scaledFlow_zero]
  exact (congrFun h t).symm

theorem core_i_closes_of_quarter_hit (b t : ℝ)
    (hx : scaledFlow t (chart .i ![0, b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0, b]) 2 = 1/2) :
    scaledFlow (4*t) (chart .i ![0, b]) =
      chart .i ![0, b] + scaledDeck (winding .i) := by
  let p := chart .i ![0, b]
  have hp : quarterReversor false p = p := by
    ext i
    fin_cases i <;> simp [p, quarterReversor, chart_i] <;> norm_num
  have hq : quarterReversor true (scaledFlow t p) = scaledFlow t p := by
    have hx' : scaledFlow t p 0 = 0 := hx
    have hz' : scaledFlow t p 2 = 1/2 := hz
    ext i
    fin_cases i <;> simp [quarterReversor, hx', hz'] <;> norm_num
  have htwo : scaledFlow (2*t) p = quarterReversor true p := by
    calc
      scaledFlow (2*t) p = scaledFlow t (scaledFlow t p) := by
        rw [← scaledFlow_add]; congr 1; ring
      _ = scaledFlow t (quarterReversor true (scaledFlow t p)) := by rw [hq]
      _ = quarterReversor true (scaledFlow (-t) (scaledFlow t p)) :=
        scaledFlow_quarterReversor true t (scaledFlow t p)
      _ = quarterReversor true p := by rw [← scaledFlow_add]; simp
  have hminus : scaledFlow (-(2*t)) p =
      quarterReversor false (quarterReversor true p) := by
    calc
      scaledFlow (-(2*t)) p = scaledFlow (-(2*t)) (quarterReversor false p) := by rw [hp]
      _ = quarterReversor false (scaledFlow (2*t) p) := by
        rw [scaledFlow_quarterReversor, neg_neg]
      _ = _ := by rw [htwo]
  calc
    scaledFlow (4*t) p = scaledFlow (2*t) (scaledFlow (2*t) p) := by
      rw [← scaledFlow_add]; congr 1; ring
    _ = quarterReversor true (quarterReversor false (quarterReversor true p)) := by
      rw [htwo, scaledFlow_quarterReversor, hminus]
    _ = p + scaledDeck (winding .i) := by
      ext i
      fin_cases i <;> simp [p, chart_i, quarterReversor, scaledDeck, winding] <;> norm_num

end KAM
end ABCFlow
