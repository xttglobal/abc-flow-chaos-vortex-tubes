/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReturnCovering

/-!
Compact parameter spaces with injective source maps give actual compact
first-return data. This permits branch parameters to retain all finite
intermediate coordinates and their continuous physical return times.
-/

set_option autoImplicit false

namespace ABCFlow

open Set

structure ReturnParameters (P : Type*) [TopologicalSpace P] where
  source : P → Torus
  continuous_source : Continuous source
  injective_source : Function.Injective source
  source_mem : ∀ p, source p ∈ N0
  time : P → ℝ
  continuous_time : Continuous time
  firstReturn : ∀ p, IsFirstReturn N0 (source p) (time p)

namespace ReturnParameters

variable {P : Type*} [TopologicalSpace P] [CompactSpace P]

noncomputable def sourceHomeomorph (B : ReturnParameters P) : P ≃ₜ range B.source := by
  apply Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofInjective B.source B.injective_source)
  exact B.continuous_source.subtype_mk _

theorem sourceHomeomorph_apply (B : ReturnParameters P) (p : P) :
    (B.sourceHomeomorph p : Torus) = B.source p := rfl

theorem source_symm (B : ReturnParameters P) (x : range B.source) :
    B.source (B.sourceHomeomorph.symm x) = (x : Torus) :=
  congrArg Subtype.val (B.sourceHomeomorph.apply_symm_apply x)

noncomputable def data (B : ReturnParameters P) : CompactReturnData where
  domain := range B.source
  compact := isCompact_range B.continuous_source
  subset_N0 := by rintro _ ⟨p, rfl⟩; exact B.source_mem p
  time x := B.time (B.sourceHomeomorph.symm x)
  continuous_time := B.continuous_time.comp B.sourceHomeomorph.symm.continuous
  firstReturn x := by
    have h := B.firstReturn (B.sourceHomeomorph.symm x)
    rw [B.source_symm] at h
    exact h

noncomputable def label (B : ReturnParameters P) (b : P → Fin 2) : B.data.domain → Fin 2 :=
  b ∘ B.sourceHomeomorph.symm

theorem label_continuous (B : ReturnParameters P) {b : P → Fin 2} (hb : Continuous b) :
    Continuous (B.label b) := hb.comp B.sourceHomeomorph.symm.continuous

theorem data_time (B : ReturnParameters P) (p : P) :
    B.data.time (B.sourceHomeomorph p) = B.time p := by
  change B.time (B.sourceHomeomorph.symm (B.sourceHomeomorph p)) = _
  rw [Homeomorph.symm_apply_apply]

theorem data_label (B : ReturnParameters P) (b : P → Fin 2) (p : P) :
    B.label b (B.sourceHomeomorph p) = b p := by
  change b (B.sourceHomeomorph.symm (B.sourceHomeomorph p)) = _
  rw [Homeomorph.symm_apply_apply]

theorem data_returnPoint (B : ReturnParameters P) (p : P) :
    B.data.returnPoint (B.sourceHomeomorph p) = torusFlow (B.time p) (B.source p) := by
  rw [CompactReturnData.returnPoint, B.data_time, B.sourceHomeomorph_apply]

theorem coordinateRelation_of_parameter (B : ReturnParameters P) (b : P → Fin 2) (p : P)
    {u v : Plane} (hu : u ∈ HSet.square) (hv : v ∈ HSet.square)
    (hs : B.source p = project ((Geometry.rectangles 0).chart u))
    (ht : torusFlow (B.time p) (B.source p) = project ((Geometry.rectangles 0).chart v)) :
    B.data.coordinateRelation (B.label b) (b p) u v := by
  refine ⟨B.sourceHomeomorph p, ?_, B.data_label b p, ?_⟩
  · exact (B.data.sourceCoordinate_eq_iff _ hu).mpr hs
  · apply (B.data.targetCoordinate_eq_iff _ hv).mpr
    rw [B.data_returnPoint]
    exact ht

/-- Symbol-dependent physical roof bounds survive the compact source
parameterization and remain available to the flow-entropy comparison. -/
theorem data_time_bounds (B : ReturnParameters P) (b : P → Fin 2)
    (lower upper : Fin 2 → ℝ) (h : ∀ p, B.time p ∈ Icc (lower (b p)) (upper (b p))) :
    ∀ x : B.data.domain, B.data.time x ∈ Icc (lower (B.label b x)) (upper (B.label b x)) :=
  fun x => h (B.sourceHomeomorph.symm x)

def sum {Q : Type*} [TopologicalSpace Q] (B : ReturnParameters P) (C : ReturnParameters Q)
    (hdisjoint : ∀ p q, B.source p ≠ C.source q) : ReturnParameters (P ⊕ Q) where
  source := Sum.elim B.source C.source
  continuous_source := B.continuous_source.sumElim C.continuous_source
  injective_source := by
    intro p q h
    cases p with
    | inl p =>
      cases q with
      | inl q => exact congrArg Sum.inl (B.injective_source h)
      | inr q => exact False.elim (hdisjoint p q h)
    | inr p =>
      cases q with
      | inl q => exact False.elim (hdisjoint q p h.symm)
      | inr q => exact congrArg Sum.inr (C.injective_source h)
  source_mem := by intro p; cases p <;> first | exact B.source_mem _ | exact C.source_mem _
  time := Sum.elim B.time C.time
  continuous_time := B.continuous_time.sumElim C.continuous_time
  firstReturn := by intro p; cases p <;> first | exact B.firstReturn _ | exact C.firstReturn _

def branchLabel {Q : Type*} : P ⊕ Q → Fin 2 := Sum.elim (fun _ => 0) (fun _ => 1)

omit [CompactSpace P] in
theorem branchLabel_continuous {Q : Type*} [TopologicalSpace Q] :
    Continuous (branchLabel (P := P) (Q := Q)) := continuous_const.sumElim continuous_const

end ReturnParameters
end ABCFlow
