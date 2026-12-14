/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCorrectionDerivative
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Prod

/-! Angle-only variation of the actual vector correction. The parameter is
fixed; no parameter Cauchy loss or joint Lipschitz budget is used. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

theorem strip_convex (t : ℝ) : Convex ℝ (strip t) := by
  have he : strip t=Complex.imLm ⁻¹' Set.Ioo (-t) t := by
    ext z
    change |z.im|<t ↔ -t<z.im ∧ z.im<t
    exact abs_lt
  rw [he]
  exact (convex_Ioo (-t) t).linear_preimage Complex.imLm

end ABCFlow.Cohomological

namespace ABCFlow.Moser
open Cohomological

theorem correction_angle_norm_sub {f g : (ℂ × ℂ) → ℂ}
    {ω γ r s t Kf Kg C : ℝ} {P : Set ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    {y z w : ℂ} (hy : y∈P) (hz : z∈strip t) (hw : w∈strip t) :
    ‖correction f g ω γ (w,y)-correction f g ω γ (z,y)‖≤
      max (uAngle Kf Kg C γ r s t) (vAngle Kg C r s)*‖w-z‖ := by
  let U := correctionU (fun z => f (z,y)) (fun z => g (z,y)) ω γ
  let V := correctionV (fun z => f (z,y)) (fun z => g (z,y)) ω γ
  have ha := correction_analytic (γ := γ) (hf.slice hy) (hg.slice hy) hc hs hsr hw₁
  have hd (x : ℂ) (hx : x∈strip t) :
      HasDerivWithinAt (fun z => (U z,V z)) (deriv U x,deriv V x) (strip t) x := by
    have hh := ha x (lt_trans hx hts)
    exact (hh.1.differentiableAt.hasDerivAt.prodMk
      hh.2.differentiableAt.hasDerivAt).hasDerivWithinAt
  have hb (x : ℂ) (hx : x∈strip t) :
      ‖(deriv U x,deriv V x)‖≤max (uAngle Kf Kg C γ r s t) (vAngle Kg C r s) := by
    have hh := correction_bounds (γ := γ) (hf.slice hy) (hg.slice hy)
      hc hs hts hsr hw₁ hw₂ hx.le
    exact max_le_max hh.2.2.1 hh.2.2.2
  exact Convex.norm_image_sub_le_of_norm_hasDerivWithin_le hd hb (strip_convex t) hz hw

end ABCFlow.Moser

