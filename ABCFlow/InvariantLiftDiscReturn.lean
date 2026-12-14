/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftDiscHomeomorph

/-! The original local return map on its entire invariant filling, transported
to the standard closed disc with the original invariant-circle phase. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.Moser.AnalyticInvariantLift
open Annular
variable {K : ℂ → ℂ} {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)
variable (hρ : 0 < ρ) (e : OpenPartialHomeomorph ℂ ℂ) (he : (e : ℂ → ℂ)=K)
variable (hzero : K 0=0) (hs : L.physicalClosedDisc ρ ⊆ e.source)

def fillingReturn : L.physicalClosedDisc ρ → L.physicalClosedDisc ρ :=
  fun x => ⟨K x,by
    exact (L.physical_closed_disc_invariant hρ e he hzero hs).subset ⟨x,x.property,rfl⟩⟩

theorem filling_return_continuous : Continuous (L.fillingReturn hρ e he hzero hs) := by
  have hc : ContinuousOn K (L.physicalClosedDisc ρ) := by
    simpa only [he] using e.continuousOn.mono hs
  exact hc.restrict.subtype_mk _

theorem filling_return_bijective : Function.Bijective (L.fillingReturn hρ e he hzero hs) := by
  constructor
  · intro x y hxy
    apply Subtype.ext
    apply e.injOn (hs x.property) (hs y.property)
    rw [he]
    exact congrArg Subtype.val hxy
  · intro y
    have hy := (L.physical_closed_disc_invariant hρ e he hzero hs).symm.subset y.property
    obtain ⟨x,hx,hxy⟩ := hy
    exact ⟨⟨x,hx⟩,Subtype.ext hxy⟩

def fillingReturnHomeomorph : L.physicalClosedDisc ρ ≃ₜ L.physicalClosedDisc ρ := by
  letI : CompactSpace (L.physicalClosedDisc ρ) :=
    isCompact_iff_compactSpace.mp (L.physical_closed_disc_compact hρ)
  exact (Equiv.ofBijective (L.fillingReturn hρ e he hzero hs)
    (L.filling_return_bijective hρ e he hzero hs)).toHomeomorphOfContinuousClosed
      (L.filling_return_continuous hρ e he hzero hs)
      (L.filling_return_continuous hρ e he hzero hs).isClosedMap

theorem filling_return_homeomorph_apply (x : L.physicalClosedDisc ρ) :
    ((L.fillingReturnHomeomorph hρ e he hzero hs x) : ℂ)=K x := rfl

def phaseDiscReturnHomeomorph : Metric.closedBall (0 : ℂ) 1 ≃ₜ Metric.closedBall (0 : ℂ) 1 :=
  ((L.phaseDiscHomeomorph hρ).trans (L.fillingReturnHomeomorph hρ e he hzero hs)).trans
    (L.phaseDiscHomeomorph hρ).symm

theorem phase_disc_return_conjugacy (x : Metric.closedBall (0 : ℂ) 1) :
    ((L.phaseDiscHomeomorph hρ (L.phaseDiscReturnHomeomorph hρ e he hzero hs x)) : ℂ)=
      K (L.phaseDiscHomeomorph hρ x) := by
  simp only [phaseDiscReturnHomeomorph,Homeomorph.trans_apply,Homeomorph.apply_symm_apply]
  rfl

theorem phase_disc_return_zero :
    L.phaseDiscReturnHomeomorph hρ e he hzero hs ⟨0,by simp⟩=⟨0,by simp⟩ := by
  apply (L.phaseDiscHomeomorph hρ).injective
  apply Subtype.ext
  simp only [L.phase_disc_return_conjugacy,L.phase_disc_homeomorph_zero,hzero]

theorem phase_disc_return_boundary (w : Circle) :
    L.phaseDiscReturnHomeomorph hρ e he hzero hs
      ⟨(w : ℂ),by simp [Metric.mem_closedBall]⟩=
      ⟨((w*Circle.exp ω : Circle) : ℂ),by simp [Metric.mem_closedBall]⟩ := by
  apply (L.phaseDiscHomeomorph hρ).injective
  apply Subtype.ext
  rw [L.phase_disc_return_conjugacy,L.phase_disc_homeomorph_boundary,
    L.phase_disc_homeomorph_boundary,L.physical_circle_conjugacy hρ.ne']

end ABCFlow.Moser.AnalyticInvariantLift
