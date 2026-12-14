/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EventWindowTimeExtension
import ABCFlow.Departure

/-! Scalar physical-height estimates that reuse accepted trajectory tubes.
The acceleration cancellation and source parameter correlation are retained. -/
set_option autoImplicit false
namespace ABCFlow.HistoricalHeightTools
open Set

theorem acceleration_z (x : Space) :
    jacobian x (field x) 2 =
      Real.cos (x 1)*Real.cos (x 2)-Real.sin (x 0)*Real.sin (x 2) := by
  rw [jacobian_apply]
  dsimp [field]
  ring

def accelerationZBox (S C : JetChecker.Box) : RationalInterval :=
  ((C 1).mul (C 2)).add (((S 0).mul (S 2)).neg)

theorem acceleration_z_mem {x : Space} {S C : JetChecker.Box}
    (hS : ∀ i, Real.sin (x i) ∈ S i) (hC : ∀ i, Real.cos (x i) ∈ C i) :
    jacobian x (field x) 2 ∈ accelerationZBox S C := by
  rw [acceleration_z]
  exact RationalInterval.add_mem (RationalInterval.mul_mem (hC 1) (hC 2))
    (RationalInterval.neg_mem (RationalInterval.mul_mem (hS 0) (hS 2)))

theorem growth {f f' : ℝ → ℝ} (hf : ∀ r, HasDerivAt f (f' r) r)
    {s t C : ℝ} (hst : s ≤ t) (hC : ∀ r ∈ Icc s t, C ≤ f' r) :
    f s + C*(t-s) ≤ f t := by
  have hh := (convex_Icc s t).mul_sub_le_image_sub_of_le_deriv
    (fun r _ => (hf r).continuousAt.continuousWithinAt)
    (fun r _ => (hf r).differentiableAt.differentiableWithinAt)
    (fun r hr => by rw [(hf r).deriv]; exact hC r (interior_subset hr))
    s ⟨le_rfl,hst⟩ t ⟨hst,le_rfl⟩ hst
  linarith

theorem quadratic_lower {f f' f'' : ℝ → ℝ}
    (hf : ∀ r, HasDerivAt f (f' r) r)
    (hg : ∀ r, HasDerivAt f' (f'' r) r)
    {t v A : ℝ} (ht : 0 ≤ t) (hv : v ≤ f' 0)
    (hA : ∀ r ∈ Icc 0 t, A ≤ f'' r) :
    f 0 + v*t + A*t^2/2 ≤ f t := by
  have hvel (r : ℝ) (hr : r ∈ Icc 0 t) : v+A*r ≤ f' r := by
    have hh := growth hg hr.1 (fun q hq => hA q ⟨hq.1,hq.2.trans hr.2⟩)
    nlinarith
  let g : ℝ → ℝ := fun r => f r-v*r-A*r^2/2
  have hd (r : ℝ) : HasDerivAt g (f' r-v-A*r) r := by
    convert! ((hf r).sub ((hasDerivAt_id r).const_mul v)).sub
      ((((hasDerivAt_id r).pow 2).const_mul A).div_const 2) using 1 <;>
      (try dsimp [g]) <;> ring
  have hh := growth hd (C := 0) ht (fun r hr => by linarith [hvel r hr])
  dsimp [g] at hh
  nlinarith

theorem actual_quadratic_lower (x : Space) {t v A : ℝ} (ht : 0 ≤ t)
    (hv : v ≤ field x 2)
    (hA : ∀ r ∈ Icc 0 t, A ≤ jacobian (coverFlow r x) (field (coverFlow r x)) 2) :
    x 2+v*t+A*t^2/2 ≤ coverFlow t x 2 := by
  have hf (r : ℝ) := (hasDerivAt_pi.mp (coverFlow_hasDerivAt x r)) 2
  have hg (r : ℝ) := (hasDerivAt_pi.mp
    ((field_hasFDerivAt _).comp_hasDerivAt r (coverFlow_hasDerivAt x r))) 2
  simpa only [Flow.map_zero_apply] using quadratic_lower hf hg (v := v) ht
    (by simpa only [Flow.map_zero_apply] using hv) hA

theorem position_of_field_box {x : Space} {P F : JetChecker.Box} {d : ℚ}
    (hd : 0 ≤ d) (hP : ∀ i, x i ∈ P i)
    (hF : ∀ r ∈ Icc 0 (d:ℝ), ∀ i, field (coverFlow r x) i ∈ F i)
    {t : ℝ} (ht : t ∈ Icc 0 (d:ℝ)) :
    ∀ i, coverFlow t x i ∈ (P i).add ((F i).mul ⟨0,d⟩) := by
  intro i
  apply RationalInterval.scalar_meanValue_mem (convex_Icc 0 (d:ℝ))
    (fun r _ => ((hasDerivAt_pi.mp (coverFlow_hasDerivAt x r)) i).hasDerivWithinAt)
    (show (0:ℝ) ∈ Icc 0 (d:ℝ) from ⟨le_rfl,by exact_mod_cast hd⟩) ht
    (by simpa only [Flow.map_zero_apply] using hP i) (fun r hr => hF r hr i)
  change ((0:ℚ):ℝ) ≤ t-0 ∧ t-0 ≤ (d:ℝ)
  simpa only [sub_zero,Rat.cast_zero] using And.intro ht.1 ht.2

theorem endpoint_height_upper (x : Space) {s t v H : ℝ} (hst : t ≤ s)
    (hH : coverFlow s x 2 ≤ H)
    (hv : ∀ r ∈ Icc t s, v ≤ field (coverFlow r x) 2) :
    coverFlow t x 2 ≤ H-v*(s-t) := by
  have hh := growth (fun r => (hasDerivAt_pi.mp (coverFlow_hasDerivAt x r)) 2) hst hv
  linarith

theorem source_line_derivative (N : HSet) (u : Plane) (r : ℝ) :
    HasDerivAt (fun r => field (N.chart (fun j => r*u j)) 2)
      ((-Real.sin (N.chart (fun j => r*u j) 0)*N.exit 0+
          Real.cos (N.chart (fun j => r*u j) 1)*N.exit 1)*u 0+
       (-Real.sin (N.chart (fun j => r*u j) 0)*N.entry 0+
          Real.cos (N.chart (fun j => r*u j) 1)*N.entry 1)*u 1) r := by
  have hc (i : Fin 2) : HasDerivAt
      (fun r => N.center i+(r*u 0)*N.exit i+(r*u 1)*N.entry i)
      (u 0*N.exit i+u 1*N.entry i) r := by
    convert! ((((hasDerivAt_id r).mul_const (u 0)).mul_const (N.exit i)).const_add
      (N.center i)).add (((hasDerivAt_id r).mul_const (u 1)).mul_const (N.entry i)) using 1 <;>
      simp only [one_mul,id_eq,Pi.add_apply]
  convert! (Real.hasDerivAt_sin _ |>.comp r (hc 1)).add
    (Real.hasDerivAt_cos _ |>.comp r (hc 0)) using 1 <;>
    (try dsimp [field,HSet.chart]) <;> ring

theorem source_field_mem (N : HSet) {u : Plane} {B : Fin 2 → RationalInterval}
    {J G0 G1 : RationalInterval} (hu : ∀ j, u j ∈ B j)
    (hJ : field (N.chart 0) 2 ∈ J)
    (hG0 : ∀ r ∈ Icc (0:ℝ) 1,
      -Real.sin (N.chart (fun j => r*u j) 0)*N.exit 0+
        Real.cos (N.chart (fun j => r*u j) 1)*N.exit 1 ∈ G0)
    (hG1 : ∀ r ∈ Icc (0:ℝ) 1,
      -Real.sin (N.chart (fun j => r*u j) 0)*N.entry 0+
        Real.cos (N.chart (fun j => r*u j) 1)*N.entry 1 ∈ G1) :
    field (N.chart u) 2 ∈ J.add (((G0.mul (B 0)).add (G1.mul (B 1))).mul ⟨0,1⟩) := by
  have hh := RationalInterval.scalar_meanValue_mem (convex_Icc (0:ℝ) 1)
    (fun r _ => (source_line_derivative N u r).hasDerivWithinAt)
    (show (0:ℝ) ∈ Icc (0:ℝ) 1 by norm_num)
    (show (1:ℝ) ∈ Icc (0:ℝ) 1 by norm_num)
    (show field (N.chart (fun j => (0:ℝ)*u j)) 2 ∈ J by
      simpa only [HSet.chart,Pi.zero_apply,zero_mul] using hJ)
    (fun r hr => RationalInterval.add_mem
      (RationalInterval.mul_mem (hG0 r hr) (hu 0))
      (RationalInterval.mul_mem (hG1 r hr) (hu 1)))
    (show (1:ℝ)-0 ∈ (⟨0,1⟩:RationalInterval) by constructor <;> norm_num)
  simpa only [one_mul] using hh

end ABCFlow.HistoricalHeightTools
