/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.LocalFieldAcceleration
import ABCFlow.TiltedEventCenter

/-! Section-window specialization of the generic local field bounds. -/
set_option autoImplicit false
namespace ABCFlow.LocalEventAcceleration
open Set QuadraticStepCertificate

theorem rawMap_mem_of_local_field {e : Fin 9} (B : SectionLegWindow e)
    (u : HSet.square) (i : Fin 2) (a : ℝ) (s : ℝ)
    {d : ℚ} (hd : 0 ≤ d) {C J : RationalInterval}
    (hC : (Geometry.rectangles (Geometry.target e)).coordinates
      (coverFlow s ((Geometry.rectangles (Geometry.source e)).chart u) - deck B.offset) i -
        a * (coverFlow s ((Geometry.rectangles (Geometry.source e)).chart u) 2 - B.window.level) ∈ C)
    (hJ : ∀ t, |t-s| ≤ (d:ℝ) → SectionLegWindow.tiltedRow e i a
      (field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u))) ∈ J)
    (ht : |B.time u-s| ≤ (d:ℝ)) :
    B.rawMap u i ∈ C.add (J.mul ((RationalInterval.point 0).pad d)) := by
  let N := Geometry.rectangles (Geometry.source e)
  let M := Geometry.rectangles (Geometry.target e)
  let f : ℝ → ℝ := fun t => M.coordinates (coverFlow t (N.chart u) - deck B.offset) i -
    a * (coverFlow t (N.chart u) 2 - B.window.level)
  let f' : ℝ → ℝ := fun t => SectionLegWindow.tiltedRow e i a (field (coverFlow t (N.chart u)))
  have hf : ∀ t, HasDerivAt f (f' t) t := by
    intro t
    have hp := coverFlow_hasDerivAt (N.chart u) t
    have hm := (M.coordinates_hasFDerivAt _).comp_hasDerivAt t (hp.sub_const (deck B.offset))
    have hx := (hasFDerivAt_apply i _).comp_hasDerivAt t hm
    have hz := (hasFDerivAt_apply 2 _).comp_hasDerivAt t hp
    exact hx.sub ((hz.sub_const B.window.level).const_mul a)
  have hd' : (0:ℝ) ≤ d := Rat.cast_nonneg.mpr hd
  have hs : s ∈ Icc (s-(d:ℝ)) (s+(d:ℝ)) := ⟨by linarith,by linarith⟩
  have ht' : B.time u ∈ Icc (s-(d:ℝ)) (s+(d:ℝ)) :=
    ⟨by linarith [(abs_le.mp ht).1],by linarith [(abs_le.mp ht).2]⟩
  have hV : B.time u-s ∈ (RationalInterval.point 0).pad d := by
    apply RationalInterval.pad_mem (RationalInterval.mem_point 0)
    simpa only [Rat.cast_zero,sub_zero] using ht
  have hh := RationalInterval.scalar_meanValue_mem (convex_Icc _ _)
    (fun t _ => (hf t).hasDerivWithinAt) hs ht' hC
    (fun t ht => hJ t (abs_le.mpr ⟨by linarith [ht.1],by linarith [ht.2]⟩)) hV
  have hz : coverFlow (B.time u) (N.chart u) 2 = B.window.level :=
    B.window.hitPoint_level (B.input u)
  change M.coordinates (coverFlow (B.time u) (N.chart u) - deck B.offset) i -
    a * (coverFlow (B.time u) (N.chart u) 2 - B.window.level) ∈ _ at hh
  rw [hz,sub_self,mul_zero,sub_zero] at hh
  exact hh

end ABCFlow.LocalEventAcceleration
