/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularInvariantFamily
import ABCFlow.InvariantLiftSelectedMeasure

/-! Select the actual annular invariant lifts into the schedule-independent
family. Whole-band continuity, nonlinear twist and comparison are explicit
remaining analytic gates; no regularity of the selection is assumed. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory

namespace ABCFlow.Annular
open Moser Moser.Geometric

variable {K : ℂ → ℂ} {α τ a q t A : ℝ} {D : ExtensionData K α τ}
variable (P : PerfectInvariantFamily D a q t A)

variable (ht2 : t ≤ 1/2)
variable (hcont : ContinuousOn (D.lift (t^2)) (NormalizedProfiles.realBand (1/2) (5/2)))
variable (htwist : (∀ θ, StrictMonoOn (NormalizedProfiles.angularMap (D.lift (t^2)) θ) (Icc (1/2) (5/2))) ∨
  (∀ θ, StrictAntiOn (NormalizedProfiles.angularMap (D.lift (t^2)) θ) (Icc (1/2) (5/2))))
include ht2 hcont htwist

theorem PerfectInvariantFamily.selected_family :
    ∃ S : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
      S.lowerRadius=1/2 ∧ S.upperRadius=5/2 := by
  classical
  choose c hc1 hc2 hfreq L hw hc hdisp using
    (fun ω : P.frequencies => P.curves ω ω.property)
  let S : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies := {
    domain := fun ω => domainSequence (analyticWidth a q) (radiusSeq t) (c ω) 0
    data := L
    lowerRadius := 1/2
    upperRadius := 5/2
    lower := fun ω => by rw [hc ω]; linarith [hc1 ω,hdisp ω]
    upper := fun ω => by rw [hc ω]; linarith [hc2 ω,hdisp ω]
    frequency_compact := P.compact
    irrational := fun ω => (P.rotation ω ω.property).irrational
    continuous := hcont
    twist := htwist }
  exact ⟨S,rfl,rfl⟩

theorem PerfectInvariantFamily.selected_positive_area {B : ℝ} (hB : 0 ≤ B)
    (hbound : ∀ θ r s : ℝ, r ∈ Icc (1/2) (5/2) → s ∈ Icc (1/2) (5/2) →
      |NormalizedProfiles.angularMap (D.lift (t^2)) θ r-
        NormalizedProfiles.angularMap (D.lift (t^2)) θ s| ≤ B*|r-s|) :
    ∃ S : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
      S.lowerRadius=1/2 ∧ S.upperRadius=5/2 ∧ 0 < volume S.planarUnion := by
  obtain ⟨S,hlo,hup⟩ := P.selected_family ht2 hcont htwist
  refine ⟨S,hlo,hup,?_⟩
  apply S.planar_union_positive_volume (by rw [hlo]; norm_num) hB _ P.positive
  simpa only [hlo,hup] using hbound

end ABCFlow.Annular

