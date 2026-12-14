/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.ConditionalSameLaw
import Foundations.Entropy.Metric.AlgebraSelector
import Mathlib.Topology.MetricSpace.Basic

/-! A finite orbit cover gives an actual measurable selector and finite name
decoder. Decoding errors can occur only outside the fixed separated cores. -/
noncomputable section
open MeasureTheory Set
namespace Foundations.Entropy.Metric
variable {X : Type*} [MeasurableSpace X]

/-- Select an actual member of a finite measurable cover, even with overlaps. -/
theorem exists_measurable_finite_cover_selector (q : ℕ) (A : Fin (q+1) → Set X)
    (hA : ∀ j, MeasurableSet (A j)) (hcover : ∀ x, ∃ j, x ∈ A j) :
    ∃ β : X → Fin (q+1), Measurable β ∧ ∀ x, x ∈ A (β x) := by
  refine ⟨algebraSelector q A,measurable_algebraSelector q A hA,?_⟩
  intro x
  have hh : ∃ j, membershipPattern A x j = true := by
    obtain ⟨j,hj⟩ := hcover x
    exact ⟨j,by simp [membershipPattern,hj]⟩
  have h := selectLabel_true q (membershipPattern A x) hh
  simpa [membershipPattern,algebraSelector,Function.comp_apply] using h

variable [MetricSpace X] [BorelSpace X]
variable {J : Type*} [Fintype J] [Nonempty J]

/-- Decode every orbit coordinate whenever it lies in a compact-core label.
Only separation and fiber containment are used; the same cores and radius
may be used for every word length. -/
theorem exists_finite_orbit_cover_decoder (T : X → X) (hT : Continuous T)
    (ξ : X → J) (K : J → Set X) (hK : ∀ j, K j ⊆ ξ ⁻¹' {j})
    (ρ : ℝ) (hsep : ∀ i j, i ≠ j → ∀ x ∈ K i, ∀ y ∈ K j, 2*ρ < dist x y)
    (n q : ℕ) (c : Fin (q+1) → X)
    (hcover : ∀ x, ∃ b, ∀ i : Fin n, dist (T^[i.val] x) (T^[i.val] (c b)) < ρ) :
    ∃ (β : X → Fin (q+1)) (d : Fin (q+1) → Fin n → J),
      Measurable β ∧ ∀ i : Fin n,
        {x | ξ (T^[i.val] x) ≠ d (β x) i} ⊆ (T^[i.val]) ⁻¹' (⋃ j, K j)ᶜ := by
  classical
  let A : Fin (q+1) → Set X := fun b =>
    {x | ∀ i : Fin n, dist (T^[i.val] x) (T^[i.val] (c b)) < ρ}
  have hA : ∀ b, MeasurableSet (A b) := by
    intro b
    dsimp only [A]
    rw [setOf_forall]
    exact MeasurableSet.iInter (fun i : Fin n =>
      measurableSet_lt ((hT.iterate i.val).dist continuous_const).measurable measurable_const)
  obtain ⟨β,hβ,hβmem⟩ := exists_measurable_finite_cover_selector q A hA hcover
  let d : Fin (q+1) → Fin n → J := fun b i =>
    if h : ∃ j, ∃ y ∈ K j, dist y (T^[i.val] (c b)) < ρ then Classical.choose h
    else Classical.choice inferInstance
  have hdecode : ∀ b i j x, x ∈ K j → dist x (T^[i.val] (c b)) < ρ → d b i = j := by
    intro b i j x hx hdist
    have hex : ∃ k, ∃ y ∈ K k, dist y (T^[i.val] (c b)) < ρ := ⟨j,x,hx,hdist⟩
    have hd : d b i = Classical.choose hex := by simp only [d,dif_pos hex]
    rw [hd]
    obtain ⟨y,hy,hyball⟩ := Classical.choose_spec hex
    by_contra hne
    have hs := hsep (Classical.choose hex) j hne y hy x hx
    have ht := dist_triangle y (T^[i.val] (c b)) x
    rw [dist_comm (T^[i.val] (c b)) x] at ht
    linarith
  refine ⟨β,d,hβ,?_⟩
  intro i x hx hgood
  obtain ⟨j,hj⟩ := mem_iUnion.mp hgood
  have hb := hβmem x i
  have hd := hdecode (β x) i j (T^[i.val] x) hj hb
  exact hx ((hK j hj).trans hd.symm)

end Foundations.Entropy.Metric
