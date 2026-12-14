/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.Connected.Basic

/-! Separation and nesting for domains with a connected explicit exterior.
These are general topology lemmas, not a Jordan-curve theorem. -/
set_option autoImplicit false

namespace ABCFlow.DomainTopology
open Set
variable {X : Type*} [TopologicalSpace X]

theorem connected_avoiding_frontier {S U : Set X} (hS : IsPreconnected S)
    (hU : IsOpen U) (hd : Disjoint S (frontier U)) :
    S⊆U ∨ S⊆(closure U)ᶜ := by
  apply hS.subset_or_subset hU isClosed_closure.isOpen_compl
    (disjoint_compl_right.mono_left subset_closure)
  intro x hx
  by_cases hu : x∈U
  · exact Or.inl hu
  · right
    intro hc
    apply Set.disjoint_left.mp hd hx
    rw [hU.frontier_eq]
    exact ⟨hc,hu⟩

theorem nested_of_disjoint_frontiers {D E : Set X}
    (hD : IsOpen D) (hE : IsOpen E) (hreg : interior (closure D)=D)
    (hDc : IsPreconnected D) (hExt : IsPreconnected (closure D)ᶜ)
    (hEc : IsPreconnected (frontier E))
    (hcommon : (D∩E).Nonempty)
    (hfar : ((closure D)ᶜ∩(closure E)ᶜ).Nonempty)
    (hd : Disjoint (frontier D) (frontier E)) : D⊆E ∨ E⊆D := by
  rcases connected_avoiding_frontier hEc hD hd.symm with hin | hout
  · right
    have havoid : Disjoint (closure D)ᶜ (frontier E) := by
      apply Set.disjoint_left.mpr
      intro x hx he
      exact hx (subset_closure (hin he))
    have hext : (closure D)ᶜ⊆(closure E)ᶜ := by
      rcases connected_avoiding_frontier hExt hE havoid with hbad | hgood
      · obtain ⟨x,hx,hxe⟩ := hfar
        exact False.elim (hxe (subset_closure (hbad hx)))
      · exact hgood
    have hsub : E⊆closure D := by
      intro x hx
      by_contra hnot
      exact hext hnot (subset_closure hx)
    rw [← hreg]
    exact interior_maximal hsub hE
  · left
    have havoid : Disjoint D (frontier E) := by
      apply Set.disjoint_left.mpr
      intro x hx he
      exact hout he (subset_closure hx)
    rcases connected_avoiding_frontier hDc hE havoid with hgood | hbad
    · exact hgood
    · obtain ⟨x,hxd,hxe⟩ := hcommon
      exact False.elim (hbad hxd (subset_closure hxe))

theorem open_gap_of_nested_disjoint_frontiers {A B : Set X}
    (hA : IsOpen A) (hB : IsOpen B) (hAB : A⊆B)
    (hd : Disjoint (frontier A) (frontier B)) (hne : (frontier B).Nonempty) :
    (B\closure A).Nonempty := by
  obtain ⟨x,hx⟩ := hne
  have hxb : x∉B := by
    rw [hB.frontier_eq] at hx
    exact hx.2
  have hxa : x∉closure A := by
    intro hcl
    have hfa : x∈frontier A := by
      rw [hA.frontier_eq]
      exact ⟨hcl,fun ha => hxb (hAB ha)⟩
    exact Set.disjoint_left.mp hd hfa hx
  have hclb : x∈closure B := frontier_subset_closure hx
  obtain ⟨y,hya,hyb⟩ := mem_closure_iff.mp hclb (closure A)ᶜ isClosed_closure.isOpen_compl hxa
  exact ⟨y,hyb,hya⟩

end ABCFlow.DomainTopology

