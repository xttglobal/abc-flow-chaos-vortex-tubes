/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMFilledFamilies
import ABCFlow.KAMTransverseFamilies

/-! Uniform positive density on the entire retained chart and hence every
whole filling of the same selected family. Restriction precedes the existing
family construction; its selected witnesses and quantitative output persist. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)

theorem uniform_positive_density_filled_families (R : LocalDiscReturnNeighborhood N)
    (hm : m ∈ fluxBox c) (e : OpenPartialHomeomorph ℂ ℂ)
    (he : (e : ℂ → ℂ) = K) (he0 : (0 : ℂ) ∈ e.source) (hzero : K 0 = 0)
    {α τ s r : ℝ} (D : ExtensionData K α τ)
    (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) (hr : 0 < r) :
    ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
      (∀ w ∈ C'.domain, 0 < density c (N.normalFormSectionChart z H w)) ∧
      ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
        0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
        ∀ (t : ℝ) (ht : 0 < t), t ≤ t0 →
          ∃ P : PerfectInvariantFamily D a q t A,
          ∃ S' : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
            S'.lowerRadius = 1/2 ∧ S'.upperRadius = 5/2 ∧
            C'.FilledFamilyGeometry S' R e (pow_pos ht 2).ne' r := by
  obtain ⟨C0,hsub0,hpositive⟩ := C.exists_restrict_neighborhood (positive_density_nhds c hm)
  obtain ⟨C',hsub,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C0.uniform_filled_families R hm e he he0 hzero D hs hτ hK hr
  refine ⟨C',hsub.trans hsub0,?_,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩
  intro w hw
  exact hpositive w (hsub hw)

theorem FilledFamilyGeometry.filling_density_pos
    {ρ : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}
    (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)
    {R : LocalDiscReturnNeighborhood N} {e : OpenPartialHomeomorph ℂ ℂ} {hρ : ρ ≠ 0} {r : ℝ}
    (G : C.FilledFamilyGeometry S R e hρ r)
    (hpositive : ∀ w ∈ C.domain, 0 < density c (N.normalFormSectionChart z H w))
    (η : Ω) (w : ℂ) (hw : w ∈ (S.data η).physicalClosedDisc ρ) :
    0 < density c (N.normalFormSectionChart z H w) :=
  hpositive w (G.closure_chart η hw)

end ABCFlow.KAM.NormalFormChartNeighborhood
