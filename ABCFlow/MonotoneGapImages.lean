/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CompactRealGaps

/-! Continuous monotone images of compact real sets retain their missing-value gaps. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.CompactRealGaps
open Set Function

def leftLabel {S : Set ℝ} (g : Gap S) : S := ⟨g.val.1, g.property.1⟩
def rightLabel {S : Set ℝ} (g : Gap S) : S := ⟨g.val.2, g.property.2.1⟩
def valueGap {S : Set ℝ} (v : S → ℝ) (g : Gap S) : Set ℝ :=
  Ioo (v (leftLabel g)) (v (rightLabel g))

theorem value_gap_cuts {S : Set ℝ} {v : S → ℝ} (hv : Monotone v)
    (g : Gap S) {r : ℝ} (hr : r ∈ valueGap v g) :
    IsGreatest {a : S | v a ≤ r} (leftLabel g) ∧
      IsLeast {a : S | r ≤ v a} (rightLabel g) := by
  constructor
  · refine ⟨hr.1.le, ?_⟩
    intro c hc
    apply le_of_not_gt
    intro hac
    have hbc : rightLabel g ≤ c := by
      apply le_of_not_gt
      intro hcb
      exact Set.disjoint_left.mp g.property.2.2.2 ⟨hac,hcb⟩ c.property
    exact (not_le_of_gt hr.2) ((hv hbc).trans hc)
  · refine ⟨hr.2.le, ?_⟩
    intro c hc
    apply le_of_not_gt
    intro hcb
    have hca : c ≤ leftLabel g := by
      apply le_of_not_gt
      intro hac
      exact Set.disjoint_left.mp g.property.2.2.2 ⟨hac,hcb⟩ c.property
    exact (not_le_of_gt hr.1) (hc.trans (hv hca))

theorem value_gap_excludes_range {S : Set ℝ} {v : S → ℝ} (hv : Monotone v)
    (g : Gap S) : Disjoint (valueGap v g) (range v) := by
  apply Set.disjoint_left.mpr
  intro r hr hmem
  obtain ⟨c,hc⟩ := hmem
  have hh := value_gap_cuts hv g hr
  have ha := hh.1.2 (show c ∈ {a : S | v a ≤ r} from hc.le)
  have hb := hh.2.2 (show c ∈ {a : S | r ≤ v a} from hc.ge)
  exact (not_le_of_gt g.property.2.2.1) (show g.val.2 ≤ g.val.1 from hb.trans ha)

theorem value_gaps_pairwise {S : Set ℝ} {v : S → ℝ} (hv : Monotone v) :
    Pairwise (Disjoint on valueGap v) := by
  intro g h hne
  apply Set.disjoint_left.mpr
  intro r hg hh
  have hl := (value_gap_cuts hv g hg).1.unique (value_gap_cuts hv h hh).1
  have hr := (value_gap_cuts hv g hg).2.unique (value_gap_cuts hv h hh).2
  exact hne (Subtype.ext (Prod.ext (congrArg Subtype.val hl) (congrArg Subtype.val hr)))

theorem exists_value_gap_of_cuts {S : Set ℝ} (hS : IsCompact S) {v : S → ℝ}
    (hc : Continuous v) (hv : Monotone v) {r : ℝ} (hr : r ∉ range v)
    (hl : ({a : S | v a ≤ r} : Set S).Nonempty)
    (hu : ({a : S | r ≤ v a} : Set S).Nonempty) :
    ∃ g : Gap S, r ∈ valueGap v g := by
  letI : CompactSpace S := isCompact_iff_compactSpace.mp hS
  obtain ⟨a, ha, hmax⟩ := (isClosed_le hc continuous_const).isCompact.exists_isMaxOn
    hl (continuous_subtype_val.continuousOn : ContinuousOn (fun a : S => a.val) _)
  obtain ⟨b, hb, hmin⟩ := (isClosed_le continuous_const hc).isCompact.exists_isMinOn
    hu (continuous_subtype_val.continuousOn : ContinuousOn (fun a : S => a.val) _)
  have har : v a < r := lt_of_le_of_ne ha (fun he => hr ⟨a,he⟩)
  have hrb : r < v b := lt_of_le_of_ne hb (fun he => hr ⟨b,he.symm⟩)
  have hab : a.val < b.val := by
    by_contra hn
    have he := hv (show b ≤ a from le_of_not_gt hn)
    exact (not_le_of_gt (har.trans hrb)) he
  have hd : Disjoint (Ioo a.val b.val) S := by
    apply Set.disjoint_left.mpr
    intro c hcI hcS
    rcases le_total (v ⟨c,hcS⟩) r with hcr | hrc
    · exact (not_le_of_gt hcI.1) (hmax hcr)
    · exact (not_le_of_gt hcI.2) (hmin hrc)
  exact ⟨⟨(a.val,b.val),a.property,b.property,hab,hd⟩,har,hrb⟩

end ABCFlow.CompactRealGaps

