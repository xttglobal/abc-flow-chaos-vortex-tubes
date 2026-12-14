/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.IntervalAreaOrder
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-! Exact area labels for continuous Circle radii and compact ordered families. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry
open Set

def angleInterval : C(Icc (0 : ℝ) (2 * Real.pi), Circle) :=
  ⟨fun θ => Circle.exp θ, Circle.exp.continuous.comp continuous_subtype_val⟩

def circleProfile (ρ : C(Circle, ℝ)) : RotationAverage.IntervalProfile (2 * Real.pi) :=
  ρ.comp angleInterval

def circleArea (ρ : C(Circle, ℝ)) : ℝ :=
  RotationAverage.intervalArea Real.two_pi_pos.le (circleProfile ρ)

theorem circle_profile_injective : Function.Injective circleProfile := by
  have hs : Circle.exp '' Icc (0 : ℝ) (2 * Real.pi) = univ := by
    simpa only [zero_add, Circle.exp_surjective.range_eq] using
      Circle.periodic_exp.image_Icc Real.two_pi_pos 0
  intro ρ σ he
  ext w
  have hw : w ∈ Circle.exp '' Icc (0 : ℝ) (2 * Real.pi) := by rw [hs]; trivial
  obtain ⟨θ, hθ, hw⟩ := hw
  have hv := congrArg
    (fun f : RotationAverage.IntervalProfile (2 * Real.pi) => f ⟨θ, hθ⟩) he
  change ρ (Circle.exp θ) = σ (Circle.exp θ) at hv
  rwa [hw] at hv

theorem circle_area_continuous : Continuous circleArea :=
  (RotationAverage.interval_area_continuous Real.two_pi_pos.le).comp
    (ContinuousMap.continuous_precomp angleInterval)

theorem circle_area_eq (ρ : C(Circle, ℝ)) :
    circleArea ρ = RotationAverage.radialArea (2 * Real.pi) (fun θ => ρ (Circle.exp θ)) :=
  RotationAverage.interval_area_restrict Real.two_pi_pos.le
    (fun θ => ρ (Circle.exp θ)) (ρ.continuous.comp Circle.exp.continuous)

theorem circle_area_strict {ρ σ : C(Circle, ℝ)}
    (hp : ∀ w, 0 ≤ ρ w) (ho : ∀ w, ρ w ≤ σ w) (hne : ρ ≠ σ) :
    circleArea ρ < circleArea σ :=
  RotationAverage.interval_area_strict Real.two_pi_pos
    (fun θ => hp (Circle.exp θ)) (fun θ => ho (Circle.exp θ))
    (fun he => hne (circle_profile_injective he))

theorem circle_area_mono {ρ σ : C(Circle, ℝ)}
    (hp : ∀ w, 0 ≤ ρ w) (ho : ∀ w, ρ w ≤ σ w) : circleArea ρ ≤ circleArea σ := by
  rw [circle_area_eq, circle_area_eq]
  exact RotationAverage.radial_area_mono Real.two_pi_pos.le
    (ρ.continuous.comp Circle.exp.continuous) (σ.continuous.comp Circle.exp.continuous)
    (fun θ => hp (Circle.exp θ)) (fun θ => ho (Circle.exp θ))

theorem circle_area_injOn {A : Set C(Circle, ℝ)}
    (hp : ∀ ρ ∈ A, ∀ w, 0 ≤ ρ w)
    (ho : ∀ ρ ∈ A, ∀ σ ∈ A, (∀ w, ρ w ≤ σ w) ∨ (∀ w, σ w ≤ ρ w)) :
    Set.InjOn circleArea A := by
  intro ρ hρ σ hσ he
  by_contra hn
  rcases ho ρ hρ σ hσ with hl | hr
  · exact (circle_area_strict (hp ρ hρ) hl hn).ne he
  · exact (circle_area_strict (hp σ hσ) hr (fun hh => hn hh.symm)).ne he.symm

theorem circle_area_closedEmbedding {A : Set C(Circle, ℝ)} (hA : IsCompact A)
    (hp : ∀ ρ ∈ A, ∀ w, 0 ≤ ρ w)
    (ho : ∀ ρ ∈ A, ∀ σ ∈ A, (∀ w, ρ w ≤ σ w) ∨ (∀ w, σ w ≤ ρ w)) :
    Topology.IsClosedEmbedding (fun ρ : A => circleArea ρ.val) := by
  letI : CompactSpace A := isCompact_iff_compactSpace.mp hA
  apply (circle_area_continuous.comp continuous_subtype_val).isClosedEmbedding
  intro ρ σ he
  exact Subtype.ext (circle_area_injOn hp ho ρ.property σ.property he)

end ABCFlow.RadialGeometry

