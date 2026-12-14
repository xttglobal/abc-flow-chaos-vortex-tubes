/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalFlightTimes

/-! Uniqueness of physical first-return segment coordinates. Closed segment
representations differ only at a return seam. These statements use actual
first returns and do not assume the derivative enclosure. -/
set_option autoImplicit false
namespace ABCFlow
open Set

namespace IsFirstReturn

theorem segment_unique {N : Set Torus} {x y : Torus} {a b s t : ℝ}
    (hx : x ∈ N) (hy : y ∈ N)
    (ha : IsFirstReturn N x a) (hb : IsFirstReturn N y b)
    (hs : s ∈ Ico 0 a) (ht : t ∈ Ico 0 b)
    (he : torusFlow s x = torusFlow t y) : x = y ∧ s = t := by
  have hshift : torusFlow (t - s) y = x := by
    have h := congrArg (torusFlow (-s)) he
    simpa [← Flow.map_add, sub_eq_add_neg, add_comm] using h.symm
  have hshift' : torusFlow (s - t) x = y := by
    have h := congrArg (torusFlow (-t)) he
    simpa [← Flow.map_add, sub_eq_add_neg, add_comm] using h
  have hst : s = t := by
    rcases lt_trichotomy s t with h | h | h
    · exact False.elim (hb.2.2 (t - s) (by constructor <;> linarith [hs.1, ht.2])
        (hshift.symm ▸ hx))
    · exact h
    · exact False.elim (ha.2.2 (s - t) (by constructor <;> linarith [ht.1, hs.2])
        (hshift'.symm ▸ hy))
  exact ⟨by simpa [hst] using hshift.symm, hst⟩

theorem closed_segment_cases {N : Set Torus} {x y : Torus} {a b s t : ℝ}
    (hx : x ∈ N) (hy : y ∈ N)
    (ha : IsFirstReturn N x a) (hb : IsFirstReturn N y b)
    (hs : s ∈ Icc 0 a) (ht : t ∈ Icc 0 b)
    (he : torusFlow s x = torusFlow t y) :
    (x = y ∧ s = t) ∨
      (s = 0 ∧ t = b ∧ x = torusFlow b y) ∨
      (s = a ∧ t = 0 ∧ torusFlow a x = y) := by
  have hshift : torusFlow (t - s) y = x := by
    have h := congrArg (torusFlow (-s)) he
    simpa [← Flow.map_add, sub_eq_add_neg, add_comm] using h.symm
  have hshift' : torusFlow (s - t) x = y := by
    have h := congrArg (torusFlow (-t)) he
    simpa [← Flow.map_add, sub_eq_add_neg, add_comm] using h
  rcases lt_trichotomy s t with h | h | h
  · have hnot : ¬ t - s < b := fun hh =>
      hb.2.2 (t - s) ⟨sub_pos.mpr h, hh⟩ (hshift.symm ▸ hx)
    have hs0 : s = 0 := by linarith [hs.1, ht.2]
    have htb : t = b := by linarith [hs.1, ht.2]
    exact Or.inr (Or.inl ⟨hs0, htb, by simpa [hs0, htb] using hshift.symm⟩)
  · exact Or.inl ⟨by simpa [h] using hshift.symm, h⟩
  · have hnot : ¬ s - t < a := fun hh =>
      ha.2.2 (s - t) ⟨sub_pos.mpr h, hh⟩ (hshift'.symm ▸ hy)
    have ht0 : t = 0 := by linarith [ht.1, hs.2]
    have hsa : s = a := by linarith [ht.1, hs.2]
    exact Or.inr (Or.inr ⟨hsa, ht0, by simpa [hsa, ht0] using hshift'⟩)

end IsFirstReturn

namespace PhysicalReturnCocycle
noncomputable section
open CertifiedHyperbolicCocycle

def torusPhase (x : Base) : Torus := project (phase x)
def segmentPoint (x : Base) (s : ℝ) : Torus := torusFlow s (torusPhase x)

theorem torusPhase_eq_evaluate (x : Base) :
    torusPhase x = ChartSymbolicSystem.evaluate certifiedLegData x := rfl

theorem torusPhase_continuous : Continuous torusPhase :=
  project_continuous.comp phase_continuous

theorem torusPhase_injective : Function.Injective torusPhase :=
  ChartSymbolicSystem.evaluate_injective certifiedLegData

theorem torusPhase_section (x : Base) : torusPhase x ∈ sectionPlane :=
  ChartSymbolicSystem.point_section (x.val 0)

theorem time_firstReturn (x : Base) : IsFirstReturn sectionPlane (torusPhase x) (time x) := by
  have hh := certifiedLegData.firstReturn (edge x) (x.val 0).2
  rw [(edge_properties x).1] at hh
  exact hh

theorem segmentPoint_return (x : Base) : segmentPoint x (time x) = torusPhase (baseMap x) := by
  change torusFlow (time x) (project (phase x)) = project (phase (baseMap x))
  rw [torusFlow_project, phase_return, project_deck]

theorem segmentPoint_zero (x : Base) : segmentPoint x 0 = torusPhase x :=
  congrFun torusFlow.map_zero _

theorem segmentPoint_continuous : Continuous fun p : Base × ℝ => segmentPoint p.1 p.2 :=
  torusFlow.cont'.comp (continuous_snd.prodMk (torusPhase_continuous.comp continuous_fst))

theorem segmentPoint_unique {x y : Base} {s t : ℝ}
    (hs : s ∈ Ico 0 (time x)) (ht : t ∈ Ico 0 (time y))
    (he : segmentPoint x s = segmentPoint y t) : x = y ∧ s = t := by
  obtain ⟨hxy, hst⟩ := (time_firstReturn x).segment_unique
    (torusPhase_section x) (torusPhase_section y) (time_firstReturn y) hs ht he
  exact ⟨torusPhase_injective hxy, hst⟩

/-- Closed representations of a physical flow point agree, or are the two
representations at one actual return endpoint. No symbolic injectivity or
cone hypothesis is used. -/
theorem segmentPoint_closed_cases {x y : Base} {s t : ℝ}
    (hs : s ∈ Icc 0 (time x)) (ht : t ∈ Icc 0 (time y))
    (he : segmentPoint x s = segmentPoint y t) :
    (x = y ∧ s = t) ∨
      (s = 0 ∧ t = time y ∧ x = baseMap y) ∨
      (s = time x ∧ t = 0 ∧ baseMap x = y) := by
  rcases (time_firstReturn x).closed_segment_cases
    (torusPhase_section x) (torusPhase_section y) (time_firstReturn y) hs ht he with
    h | h | h
  · exact Or.inl ⟨torusPhase_injective h.1, h.2⟩
  · exact Or.inr (Or.inl ⟨h.1, h.2.1,
      torusPhase_injective (h.2.2.trans (segmentPoint_return y))⟩)
  · exact Or.inr (Or.inr ⟨h.1, h.2.1,
      torusPhase_injective ((segmentPoint_return x).symm.trans h.2.2)⟩)

end
end PhysicalReturnCocycle
end ABCFlow
