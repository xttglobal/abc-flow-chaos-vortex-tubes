/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Instances.Int
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Tactic

/-!
# Compactness of two-sided orbits of a closed partial map

The return map is only defined on the section rectangles, and its image need
not stay in their union. A closed relation is the appropriate way to retain
exactly the admissible full orbits. The finite-realisation hypothesis below
can be discharged by the rectangular path-crossing and compactness
construction in `PlanarItinerary` and `ReturnCovering`.
-/

namespace ABCFlow.ClosedOrbits

open Set

variable {X : Type*} [TopologicalSpace X]

def orbits (R : Set (X × X)) : Set (ℤ → X) :=
  {x | ∀ n, (x n, x (n + 1)) ∈ R}

theorem orbits_closed {R : Set (X × X)} (hR : IsClosed R) : IsClosed (orbits R) := by
  have heq : orbits R = ⋂ n : ℤ, {x | (x n, x (n + 1)) ∈ R} := by
    ext x
    simp [orbits]
  rw [heq]
  exact isClosed_iInter fun n => hR.preimage
    ((continuous_apply n).prodMk (continuous_apply (n + 1)))

theorem orbits_compact [CompactSpace X] {R : Set (X × X)} (hR : IsClosed R) :
    IsCompact (orbits R) := (orbits_closed hR).isCompact

/-- Every finite collection of orbit and coding constraints suffices to
realise one full two-sided coded orbit. Both positive and negative times are
included in the compactness argument. -/
theorem exists_orbit_of_finite [CompactSpace X]
    {R : Set (X × X)} (hR : IsClosed R) (C : ℤ → Set X)
    (hC : ∀ n, IsClosed (C n))
    (hfinite : ∀ s : Finset ℤ, ∃ x : ℤ → X,
      ∀ n ∈ s, x n ∈ C n ∧ (x n, x (n + 1)) ∈ R) :
    ∃ x ∈ orbits R, ∀ n, x n ∈ C n := by
  let D : ℤ → Set (ℤ → X) := fun n => {x | x n ∈ C n ∧ (x n, x (n + 1)) ∈ R}
  have hD (n : ℤ) : IsClosed (D n) :=
    ((hC n).preimage (continuous_apply n)).inter
      (hR.preimage ((continuous_apply n).prodMk (continuous_apply (n + 1))))
  obtain ⟨x, _, hx⟩ := isCompact_univ.inter_iInter_nonempty D hD (fun s => by
    obtain ⟨x, hx⟩ := hfinite s
    refine ⟨x, mem_univ _, ?_⟩
    simpa only [D, mem_iInter, mem_setOf_eq] using hx)
  have hx' : ∀ n, x n ∈ C n ∧ (x n, x (n + 1)) ∈ R := mem_iInter.mp hx
  exact ⟨x, fun n => (hx' n).2, fun n => (hx' n).1⟩

/-- Translation of a full orbit by one step, with its inverse. -/
def shift (R : Set (X × X)) : orbits R ≃ₜ orbits R where
  toFun x := ⟨fun n => x.val (n + 1), fun n => by
    simpa only [add_assoc] using x.property (n + 1)⟩
  invFun x := ⟨fun n => x.val (n - 1), fun n => by
    simpa using x.property (n - 1)⟩
  left_inv x := by apply Subtype.ext; funext n; simp
  right_inv x := by apply Subtype.ext; funext n; simp
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro n
    exact (continuous_apply (n + 1)).comp continuous_subtype_val
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro n
    exact (continuous_apply (n - 1)).comp continuous_subtype_val

omit [TopologicalSpace X] in
/-- For a relation that is single-valued in both directions, a full orbit is
determined by its point at time zero. First-return injectivity enters
the ABC application through this lemma. -/
theorem eval_zero_injective {R : Set (X × X)}
    (hforward : ∀ {x y z}, (x, y) ∈ R → (x, z) ∈ R → y = z)
    (hbackward : ∀ {x y z}, (y, x) ∈ R → (z, x) ∈ R → y = z) :
    Function.Injective (fun x : orbits R => x.val 0) := by
  intro x y h0
  apply Subtype.ext
  funext n
  induction n using Int.induction_on with
  | zero => exact h0
  | succ n hn =>
    have hx := x.property (n : ℤ)
    have hy := y.property (n : ℤ)
    rw [hn] at hx
    exact hforward hx hy
  | pred n hn =>
    have hx := x.property (-(n : ℤ) - 1)
    have hy := y.property (-(n : ℤ) - 1)
    have hid : -(n : ℤ) - 1 + 1 = -(n : ℤ) := by omega
    rw [hid, hn] at hx
    rw [hid] at hy
    simpa using hbackward hx hy

/-- The full-orbit space is homeomorphic to its set of time-zero points.
This proves compactness and continuity of backwards dynamics on the actual
invariant set without selecting incompatible finite backwards branches. -/
noncomputable def evalHomeomorph [CompactSpace X] [T2Space X]
    {R : Set (X × X)} (hR : IsClosed R)
    (hf : ∀ {x y z}, (x, y) ∈ R → (x, z) ∈ R → y = z)
    (hb : ∀ {x y z}, (y, x) ∈ R → (z, x) ∈ R → y = z) :
    orbits R ≃ₜ Set.range (fun x : orbits R => x.val 0) := by
  letI : CompactSpace (orbits R) := isCompact_iff_compactSpace.mp (orbits_compact hR)
  apply Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofInjective _ (eval_zero_injective hf hb))
  exact ((continuous_apply 0).comp continuous_subtype_val).subtype_mk _

variable {A : Type*} [TopologicalSpace A]

def code {R : Set (X × X)} (label : X → A) (x : orbits R) : ℤ → A :=
  fun n => label (x.val n)

theorem code_continuous {R : Set (X × X)} {label : X → A} (hl : Continuous label) :
    Continuous (code (R := R) label) :=
  continuous_pi fun n => hl.comp ((continuous_apply n).comp continuous_subtype_val)

omit [TopologicalSpace A] in
theorem code_semiconj (R : Set (X × X)) (label : X → A) :
    Function.Semiconj (code label) (shift R) (fun a n => a (n + 1)) := by
  intro x
  rfl

/-- The coding map is onto the full two-sided shift as soon as every finite
window of every requested sequence can be realised. The statement is over
all sequences, rather than just periodic or one-sided sequences. -/
theorem code_surjective [CompactSpace X] [T1Space A]
    {R : Set (X × X)} (hR : IsClosed R) {label : X → A} (hl : Continuous label)
    (hfinite : ∀ a : ℤ → A, ∀ s : Finset ℤ, ∃ x : ℤ → X,
      ∀ n ∈ s, label (x n) = a n ∧ (x n, x (n + 1)) ∈ R) :
    Function.Surjective (code (R := R) label) := by
  intro a
  obtain ⟨x, hx, hcode⟩ := exists_orbit_of_finite hR
    (fun n => label ⁻¹' {a n}) (fun _ => isClosed_singleton.preimage hl) (hfinite a)
  exact ⟨⟨x, hx⟩, funext hcode⟩

end ABCFlow.ClosedOrbits
