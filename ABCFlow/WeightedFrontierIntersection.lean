/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ConnectedDomainNesting
import ABCFlow.WeightedAreaNoNesting

/-! Weighted equal-area domains with explicit separation hypotheses must have
intersecting frontiers. Radial geometry and actual image transport remain inputs. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open Set MeasureTheory DomainTopology

theorem weighted_frontiers_intersect {ρ : ℂ → ℝ} {D E : Set ℂ}
    (hρ : Continuous ρ) (hD : IsOpen D) (hE : IsOpen E)
    (hDcpt : IsCompact (closure D)) (hreg : interior (closure D)=D)
    (hDc : IsPreconnected D) (hExt : IsPreconnected (closure D)ᶜ)
    (hEc : IsPreconnected (frontier E))
    (hnD : (frontier D).Nonempty) (hnE : (frontier E).Nonempty)
    (hcommon : (D∩E).Nonempty)
    (hfar : ((closure D)ᶜ∩(closure E)ᶜ).Nonempty)
    (hpD : ∀ w∈D, 0<ρ w) (hpE : ∀ w∈E, 0<ρ w)
    (heq : weightedArea ρ E=weightedArea ρ D) :
    (frontier D∩frontier E).Nonempty := by
  rw [← not_disjoint_iff_nonempty_inter]
  intro hd
  have hfinD : weightedArea ρ D≠⊤ :=
    ne_top_of_le_ne_top (weightedArea_compact_finite hρ hDcpt) (measure_mono subset_closure)
  have hfinE : weightedArea ρ E≠⊤ := by rwa [heq]
  rcases nested_of_disjoint_frontiers hD hE hreg hDc hExt hEc hcommon hfar hd with hDE | hED
  · have hgap := open_gap_of_nested_disjoint_frontiers hD hE hDE hd hnE
    have hp : 0<weightedArea ρ (E\closure D) :=
      weightedArea_open_pos hρ (hE.sdiff isClosed_closure) hgap (fun w hw => hpE w hw.1)
    exact equal_finite_mass_no_positive_gap hD.measurableSet hfinD heq hDE
      (fun _ hw => ⟨hw.1,fun hd => hw.2 (subset_closure hd)⟩) hp
  · have hgap := open_gap_of_nested_disjoint_frontiers hE hD hED hd.symm hnD
    have hp : 0<weightedArea ρ (D\closure E) :=
      weightedArea_open_pos hρ (hD.sdiff isClosed_closure) hgap (fun w hw => hpD w hw.1)
    exact equal_finite_mass_no_positive_gap hE.measurableSet hfinE heq.symm hED
      (fun _ hw => ⟨hw.1,fun he => hw.2 (subset_closure he)⟩) hp

end ABCFlow.NormalForm

