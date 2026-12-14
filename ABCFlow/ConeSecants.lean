/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ConeHullCertificate
import ABCFlow.ConeUniqueness
import ABCFlow.EventMapDerivative
import ABCFlow.IntervalMeanValue

/-! From a whole derivative hull to a secant cone inequality. Different
output rows may use different mean-value points. No vector-valued mean-value
theorem, open-square extension, or actual ABC enclosure is assumed silently. -/
set_option autoImplicit false
namespace ABCFlow.ConeSecants
open Set

/-- Scalar mean-value equality inside an arbitrary convex plane domain. -/
theorem mean_value_point {s : Set Plane} (hs : Convex ℝ s)
    {f : Plane → ℝ} {f' : Plane → Plane →L[ℝ] ℝ}
    (hf : ∀ x ∈ s, HasFDerivWithinAt f (f' x) s x)
    {u v : Plane} (hu : u ∈ s) (hv : v ∈ s) :
    ∃ p ∈ s, f v - f u = f' p (v - u) := by
  let g := (AffineMap.lineMap u v : ℝ → Plane)
  have hg : MapsTo g (Icc 0 1) s := hs.mapsTo_lineMap hu hv
  have hd : ∀ t ∈ Icc (0 : ℝ) 1,
      HasDerivWithinAt (f ∘ g) (f' (g t) (v - u)) (Icc 0 1) t := by
    intro t ht
    simpa using (hf (g t) (hg ht)).comp_hasDerivWithinAt t
      AffineMap.hasDerivWithinAt_lineMap hg
  obtain ⟨t, ht, he⟩ := exists_hasDerivAt_eq_slope (f ∘ g)
    (fun t => f' (g t) (v - u)) (by norm_num : (0 : ℝ) < 1)
    (fun t ht => (hd t ht).continuousWithinAt)
    (fun t ht => (hd t (Ioo_subset_Icc_self ht)).hasDerivAt (Icc_mem_nhds ht.1 ht.2))
  exact ⟨g t, hg (Ioo_subset_Icc_self ht), by simpa [g] using he.symm⟩

/-- All four entries of each derivative belong to the one whole-domain box. -/
def Encloses (f' : Plane → Plane →L[ℝ] Plane) (s : Set Plane)
    (D : ConeHullCertificate.Box) : Prop :=
  ∀ u ∈ s,
    f' u (HSet.coordinateDirection 0) 0 ∈ D.a ∧
    f' u (HSet.coordinateDirection 1) 0 ∈ D.b ∧
    f' u (HSet.coordinateDirection 0) 1 ∈ D.c ∧
    f' u (HSet.coordinateDirection 1) 1 ∈ D.d

theorem secant_cone {s : Set Plane} (hs : Convex ℝ s)
    {f : Plane → Plane} {f' : Plane → Plane →L[ℝ] Plane}
    (hf : ∀ u ∈ s, HasFDerivWithinAt f (f' u) s u)
    (D : ConeHullCertificate.Box) (ε : ℚ) (hcheck : ConeHullCertificate.Check D ε)
    (hD : Encloses f' s D) {u v : Plane} (hu : u ∈ s) (hv : v ∈ s) :
    (ε : ℝ) * ConeUniqueness.energy (v - u) ≤
      ConeUniqueness.quadratic (f v - f u) - ConeUniqueness.quadratic (v - u) := by
  have hrow (i : Fin 2) : ∃ p ∈ s,
      f v i - f u i = (f' p (HSet.coordinateDirection 0) i) * (v 0 - u 0) +
        (f' p (HSet.coordinateDirection 1) i) * (v 1 - u 1) := by
    obtain ⟨p, hp, he⟩ := mean_value_point hs
      (f := fun x => f x i) (f' := fun x => (ContinuousLinearMap.proj i).comp (f' x))
      (fun x hx => by
        simpa only [Function.comp_def] using!
          (ContinuousLinearMap.proj i : Plane →L[ℝ] ℝ).hasFDerivAt.comp_hasFDerivWithinAt x (hf x hx)) hu hv
    refine ⟨p, hp, ?_⟩
    calc
      f v i - f u i = ((ContinuousLinearMap.proj i).comp (f' p)) (v - u) := he
      _ = _ := by
        rw [plane_linear_apply_eq_sum]
        simp only [Fin.sum_univ_two, ContinuousLinearMap.comp_apply,
          ContinuousLinearMap.proj_apply, Pi.sub_apply]
  obtain ⟨p, hp, h0⟩ := hrow 0
  obtain ⟨q, hq, h1⟩ := hrow 1
  have h := ConeHullCertificate.sound hcheck (hD p hp).1 (hD p hp).2.1
    (hD q hq).2.2.1 (hD q hq).2.2.2 (v 0 - u 0) (v 1 - u 1)
  dsimp [ConeUniqueness.energy, ConeUniqueness.quadratic]
  rw [h0, h1]
  exact h

/-- The existing actual event-map derivative theorem suffices on the closed
square. Its whole-hull membership remains the explicit unproved input. -/
theorem event_secant_cone {e : Fin 9} (B : SectionLegWindow e)
    (D : ConeHullCertificate.Box) (ε : ℚ) (hcheck : ConeHullCertificate.Check D ε)
    (hD : Encloses B.mapDerivative HSet.square D) (u v : HSet.square) :
    (ε : ℝ) * ConeUniqueness.energy ((v : Plane) - u) ≤
      ConeUniqueness.quadratic (B.map v - B.map u) -
        ConeUniqueness.quadratic ((v : Plane) - u) := by
  exact secant_cone (convex_Icc _ _)
    (fun x hx => B.map_hasFDerivWithinAt ⟨x, hx⟩) D ε hcheck hD u.property v.property

end ABCFlow.ConeSecants
