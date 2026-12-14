/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoherentPhysicalFamilies
import ABCFlow.KAMCoreOrbitalStability
import ABCFlow.KAMCoreIPhysicalFamilies

/-! Orbital stability is attached to the same return neighborhood and core
as the coherent physical KAM family. Neighborhoods are invariant for all
real physical times. The small radius remains existential. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM

def OrbitallyStable (c : Core) (m : Plane) : Prop :=
  ∀ U : Set Torus, IsOpen U →
    range (fun t : ℝ => torusFlow t (physicalSection c m)) ⊆ U →
    ∃ V : Set Torus, IsOpen V ∧
      range (fun t : ℝ => torusFlow t (physicalSection c m)) ⊆ V ∧
      ∀ (t : ℝ) (x : Torus), x ∈ V → torusFlow t x ∈ U

theorem CoherentPhysicalFamilies.orbitallyStable
    {c : Core} {m : Plane} {T : ℝ}
    {N : AnalyticAreaReturnNeighborhood c m T}
    (h : CoherentPhysicalFamilies N) (hm : m ∈ fluxBox c) :
    OrbitallyStable c m := by
  obtain ⟨R,z,heig,hn,hσ,I,e,he,he0,hzero,C,D,hRad,hγ,hfamilies⟩ := h
  intro U hU hcore
  exact C.core_orbit_lyapunov_stable R hm e he he0 hzero D
    (s := 1) zero_lt_one hγ hRad hU hcore

/-- The physical invariant tori and stability belong to the identical
certified core-I witness, with no numerical or KAM premise. -/
theorem CoreIPhysicalFamilies.exists_stable_coherent_physical_families :
    ∃ b t : ℝ, CoreIQuarterModel.Hit b t ∧ ![0,b] ∈ recordedFixedBox .i ∧
      0 < 4*t ∧ 4*t ∈ KAMCoreIC0.periodBox ∧
      scaledFlow (4*t) (chart .i ![0,b]) = chart .i ![0,b] + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i ![0,b] (4*t),
        CoherentPhysicalFamilies N ∧ OrbitallyStable .i ![0,b] := by
  obtain ⟨b,t,hit,hm,hp,hT,hclose,N,hfamilies⟩ :=
    CoreIPhysicalFamilies.exists_coherent_physical_families
  exact ⟨b,t,hit,hm,hp,hT,hclose,N,hfamilies,
    hfamilies.orbitallyStable (recordedFixedBox_subset_fluxBox .i hm)⟩

end ABCFlow.KAM
