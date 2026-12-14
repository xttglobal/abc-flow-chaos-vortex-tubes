/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationRoofLinearFlow
import ABCFlow.FlowLocalConjugacy

/-! Two-sided seam control and connected real time turn corrected coordinates
into a global physical-time conjugacy of the original actual tube flow. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.RotationRoofData
variable {D : CompactReturnData Circle} {ω : ℝ} (Q : RotationRoofData D ω)

theorem suspension_equivariance_bottom (w : Circle) :
    ∀ᶠ t : ℝ in 𝓝 0,
      Q.suspensionHomeomorph (D.suspensionFlow t (Quotient.mk D.seamSetoid
        (⟨(w,0),le_rfl,(D.roof_pos w).le⟩ : D.closedStrip)))=
      Q.linearFlow t (Q.suspensionHomeomorph (Quotient.mk D.seamSetoid
        (⟨(w,0),le_rfl,(D.roof_pos w).le⟩ : D.closedStrip))) := by
  let p : D.closedStrip := ⟨(w,0),le_rfl,(D.roof_pos w).le⟩
  let v := D.baseMap.symm w
  let q : D.closedStrip := ⟨(v,D.roof v),(D.roof_pos v).le,le_rfl⟩
  have hseam : Quotient.mk D.seamSetoid q=Quotient.mk D.seamSetoid p := by
    simpa only [p,q,v,Homeomorph.apply_symm_apply] using D.seam_identification v
  change ∀ᶠ t : ℝ in 𝓝 0,
    Q.suspensionHomeomorph (D.suspensionFlow t (Quotient.mk _ p))=
      Q.linearFlow t (Q.suspensionHomeomorph (Quotient.mk _ p))
  have hn : Ioo (-D.roof v) (D.roof w) ∈ 𝓝 (0 : ℝ) :=
    Ioo_mem_nhds (neg_neg_of_pos (D.roof_pos v)) (D.roof_pos w)
  filter_upwards [hn] with t ht
  by_cases ht0 : 0 ≤ t
  · apply Q.suspension_equivariance_within p t
    change 0+t ∈ Icc 0 (D.roof w)
    simpa only [zero_add,mem_Icc] using And.intro ht0 ht.2.le
  · rw [← hseam]
    apply Q.suspension_equivariance_within q t
    change D.roof v+t ∈ Icc 0 (D.roof v)
    constructor <;> linarith [ht.1]

theorem suspension_equivariance_local (x : D.Suspension) :
    ∀ᶠ t : ℝ in 𝓝 0, Q.suspensionHomeomorph (D.suspensionFlow t x)=
      Q.linearFlow t (Q.suspensionHomeomorph x) := by
  induction x using Quotient.inductionOn with | h p =>
    rcases p with ⟨⟨w,s⟩,hs⟩
    by_cases hs0 : s=0
    · subst s
      exact Q.suspension_equivariance_bottom w
    by_cases hsTop : s=D.roof w
    · subst s
      rw [D.seam_identification w]
      exact Q.suspension_equivariance_bottom (D.baseMap w)
    have hsp : 0 < s := lt_of_le_of_ne hs.1 (Ne.symm hs0)
    have hsR : s < D.roof w := lt_of_le_of_ne hs.2 hsTop
    have hn : Ioo (-s) (D.roof w-s) ∈ 𝓝 (0 : ℝ) :=
      Ioo_mem_nhds (neg_neg_of_pos hsp) (sub_pos.mpr hsR)
    filter_upwards [hn] with t ht
    apply Q.suspension_equivariance_within (⟨(w,s),hs⟩ : D.closedStrip) t
    change s+t ∈ Icc 0 (D.roof w)
    constructor <;> linarith [ht.1,ht.2]

theorem suspension_equivariance (t : ℝ) (x : D.Suspension) :
    Q.suspensionHomeomorph (D.suspensionFlow t x)=
      Q.linearFlow t (Q.suspensionHomeomorph x) :=
  flow_conjugacy_of_local D.suspensionFlow Q.linearFlow Q.suspensionHomeomorph
    Q.suspensionHomeomorph.continuous Q.suspension_equivariance_local t x

theorem tube_equivariance (t : ℝ) (x : D.flowTube) :
    Q.tubeCoordinates (D.tubeFlow t x)=Q.linearFlow t (Q.tubeCoordinates x) := by
  have hh := Q.suspension_equivariance t (D.suspensionHomeomorph.symm x)
  change Q.suspensionHomeomorph (D.suspensionHomeomorph.symm (D.tubeFlow t x))=
    Q.linearFlow t (Q.suspensionHomeomorph (D.suspensionHomeomorph.symm x))
  simpa only [CompactReturnData.suspensionFlow,Homeomorph.apply_symm_apply]
    using hh

theorem tube_inverse_equivariance (t : ℝ) (y : Circle × AddCircle (1 : ℝ)) :
    D.tubeFlow t (Q.tubeCoordinates.symm y)=Q.tubeCoordinates.symm (Q.linearFlow t y) := by
  apply Q.tubeCoordinates.injective
  rw [Q.tube_equivariance,Homeomorph.apply_symm_apply,Homeomorph.apply_symm_apply]

end ABCFlow.RotationRoofData

