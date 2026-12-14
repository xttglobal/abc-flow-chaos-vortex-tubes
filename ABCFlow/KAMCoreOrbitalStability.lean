/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMUniformSolidFamilies
import ABCFlow.KAMCoreFlowTubeNeighborhood

/-! Orbital Lyapunov stability of the retained core, conditional on the
original KAM initialization. Open invariant neighborhoods are obtained from
the same localized solids. The conclusion concerns the orbit as a set and
holds for all real physical times, without a synchronized-phase assertion. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology MeasureTheory
open scoped Topology
namespace ABCFlow

theorem flow_image_interior_eq {Z : Set Torus}
    (hinv : ∀ t : ℝ, torusFlow t '' Z = Z) (t : ℝ) :
    torusFlow t '' interior Z = interior Z := by
  calc
    torusFlow t '' interior Z = interior (torusFlow t '' Z) :=
      (torusFlow.toHomeomorph t).image_interior Z
    _ = interior Z := congrArg interior (hinv t)

namespace KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable (R : LocalDiscReturnNeighborhood N) (hm : m ∈ fluxBox c)
variable (e : OpenPartialHomeomorph ℂ ℂ) (he : (e : ℂ → ℂ) = K)
variable (he0 : (0 : ℂ) ∈ e.source) (hzero : K 0 = 0)
variable {α τ s : ℝ} (D : ExtensionData K α τ)
variable (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K)
include C R hm e he he0 hzero D hs hτ hK

theorem exists_invariant_core_neighborhood_in_trueCoreFlowTube {r : ℝ} (hr : 0 < r) :
    ∃ V : Set Torus, IsOpen V ∧
      range (fun t : ℝ => torusFlow t (physicalSection c m)) ⊆ V ∧
      V ⊆ N.trueCoreFlowTube r ∧ ∀ t : ℝ, torusFlow t '' V = V := by
  obtain ⟨C',hsub,hpositive,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C.uniform_solid_families R e he hzero hm he0 D hs hτ hK hr
  obtain ⟨P,S,hlo,hup,G,Q⟩ := hfamilies (t0/2) (half_pos ht0) (by linarith)
  obtain ⟨ω,hω⟩ := MeasureTheory.nonempty_of_measure_ne_zero P.positive.ne'
  let η : P.frequencies := ⟨ω,hω⟩
  let Z := range (C'.familySolidEmbedding S R (pow_pos (half_pos ht0) 2) e he hzero G η)
  refine ⟨interior Z,isOpen_interior,Q.core_interior η,
    interior_subset.trans (Q.contained η),?_⟩
  intro t
  exact flow_image_interior_eq (Q.invariant η) t

theorem core_orbit_invariant_neighborhoods {U : Set Torus} (hU : IsOpen U)
    (hcore : range (fun t : ℝ => torusFlow t (physicalSection c m)) ⊆ U) :
    ∃ V : Set Torus, IsOpen V ∧
      range (fun t : ℝ => torusFlow t (physicalSection c m)) ⊆ V ∧
      V ⊆ U ∧ ∀ t : ℝ, torusFlow t '' V = V := by
  obtain ⟨r0,hr0,hsmall⟩ := N.exists_trueCoreFlowTube_subset hU hcore
  obtain ⟨V,hVo,hOV,hVN,hinv⟩ :=
    C.exists_invariant_core_neighborhood_in_trueCoreFlowTube R hm e he he0 hzero D hs hτ hK hr0
  exact ⟨V,hVo,hOV,hVN.trans (hsmall r0 hr0 le_rfl),hinv⟩

theorem core_orbit_lyapunov_stable {U : Set Torus} (hU : IsOpen U)
    (hcore : range (fun t : ℝ => torusFlow t (physicalSection c m)) ⊆ U) :
    ∃ V : Set Torus, IsOpen V ∧
      range (fun t : ℝ => torusFlow t (physicalSection c m)) ⊆ V ∧
      ∀ (t : ℝ) (x : Torus), x ∈ V → torusFlow t x ∈ U := by
  obtain ⟨V,hVo,hOV,hVU,hinv⟩ :=
    C.core_orbit_invariant_neighborhoods R hm e he he0 hzero D hs hτ hK hU hcore
  refine ⟨V,hVo,hOV,?_⟩
  intro t x hx
  apply hVU
  rw [← hinv t]
  exact ⟨x,hx,rfl⟩

end KAM.NormalFormChartNeighborhood
end ABCFlow
