/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMRecordedRateBounds
import ABCFlow.KAMCircleMeanBounds
import ABCFlow.KAMCoreIIPhysicalOrbit

/-! The certified physical core and its own stored return time satisfy all
four recorded roof intervals on sufficiently small section neighborhoods. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.KAM.RecordedRate

def CertifiedPeriod (c : Core) (T : ℝ) : Prop := match c with
  | .i => T ∈ KAMCoreIC0.periodBox
  | .ii => T ∈ Icc ((1238586462630:ℝ)/100000000000) ((1238586462637:ℝ)/100000000000)

theorem certified_period_interior {c : Core} {T : ℝ} (hT : CertifiedPeriod c T)
    (narrow : Bool) : T ∈ Ioo (roofLo c narrow) (roofHi c narrow) := by
  cases c
  · exact core_i_period_interior hT narrow
  · exact core_ii_period_interior hT narrow

theorem certified_physical_core_exists (c : Core) :
    ∃ m ∈ recordedFixedBox c, ∃ T : ℝ, CertifiedPeriod c T ∧
      IsLeast {t : ℝ | 0 < t ∧ torusFlow t (project (Real.pi • chart c m))=
        project (Real.pi • chart c m)} T ∧
      coverFlow T (Real.pi • chart c m)=Real.pi • chart c m+deck (winding c) ∧
      (∀ U : ℝ, U ≠ 0 → coverFlow U (Real.pi • chart c m) ≠ Real.pi • chart c m) ∧
      (∀ j : Fin 3, Tendsto
        (fun t : ℝ => (coverFlow t (Real.pi • chart c m) j-(Real.pi • chart c m) j)/t)
        atTop (𝓝 (deck (winding c) j/T))) ∧
      Nonempty (AnalyticAreaReturnNeighborhood c m T) := by
  cases c
  · exact KAMCoreIC0.core_i_physical_orbit_exists
  · exact KAMCoreIIC0.core_ii_physical_orbit_exists

theorem certified_core_roof_neighborhoods (c : Core) :
    ∃ m ∈ recordedFixedBox c, ∃ T : ℝ, CertifiedPeriod c T ∧
      IsLeast {t : ℝ | 0 < t ∧ torusFlow t (project (Real.pi • chart c m))=
        project (Real.pi • chart c m)} T ∧
      coverFlow T (Real.pi • chart c m)=Real.pi • chart c m+deck (winding c) ∧
      (∀ U : ℝ, U ≠ 0 → coverFlow U (Real.pi • chart c m) ≠ Real.pi • chart c m) ∧
      (∀ j : Fin 3, Tendsto
        (fun t : ℝ => (coverFlow t (Real.pi • chart c m) j-(Real.pi • chart c m) j)/t)
        atTop (𝓝 (deck (winding c) j/T))) ∧
      ∃ N : AnalyticAreaReturnNeighborhood c m T,
        ∀ (narrow : Bool) (z : ℂ) (H I K : ℂ → ℂ)
          (C : NormalFormChartNeighborhood N z H I K),
          ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
            ∀ w ∈ C'.domain, N.time (N.normalFormSectionChart z H w) ∈
              Ioo (roofLo c narrow) (roofHi c narrow) := by
  obtain ⟨m,hm,T,hT,hleast,hclose,hnon,hdrift,⟨N⟩⟩ := certified_physical_core_exists c
  refine ⟨m,hm,T,hT,hleast,hclose,hnon,hdrift,N,?_⟩
  intro narrow z H I K C
  exact C.exists_restrict_roof_bounds (certified_period_interior hT narrow).1
    (certified_period_interior hT narrow).2

end ABCFlow.KAM.RecordedRate

