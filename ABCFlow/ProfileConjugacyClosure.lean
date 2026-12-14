/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ProfileRadialGraph
import Mathlib.Analysis.Complex.Basic

/-! Exact common-map conjugacy is closed under joint profile/frequency limits.
The original complex map is required to be continuous on one common real band. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.NormalizedProfiles

variable {T : ℝ} [Fact (0 < T)] {m M : ℝ}

def complexReconstruct (p : Profile T) (u : ℝ) : ℂ × ℂ :=
  (((reconstruct p u).1 : ℂ), ((reconstruct p u).2 : ℂ))

def realBand (m M : ℝ) : Set (ℂ × ℂ) :=
  {z | z.1.im = 0 ∧ z.2.im = 0 ∧ m ≤ z.2.re ∧ z.2.re ≤ M}

theorem regular_reconstruct_joint_continuous :
    Continuous (fun z : regular (T := T) m M × ℝ => reconstruct z.1.val z.2) := by
  apply continuous_prod_of_continuous_lipschitzWith _ 1
  · intro p
    exact reconstruct_continuous (envelope_compatible p.property.1)
  · intro u
    apply LipschitzWith.of_dist_le_mul
    intro p q
    exact (reconstruct_profile_lipschitz u).dist_le_mul p.val q.val

theorem complex_reconstruct_joint_continuous :
    Continuous (fun z : regular (T := T) m M × ℝ => complexReconstruct z.1.val z.2) :=
  (Complex.continuous_ofReal.comp regular_reconstruct_joint_continuous.fst).prodMk
    (Complex.continuous_ofReal.comp regular_reconstruct_joint_continuous.snd)

theorem complex_reconstruct_band (p : regular (T := T) m M) (u : ℝ) :
    complexReconstruct p.val u ∈ realBand m M := by
  have hb := reconstruct_bounds p.property.1 u
  exact ⟨rfl, rfl, hb.1, hb.2.1⟩

def conjugacies (F : (ℂ × ℂ) → ℂ × ℂ) : Set (regular (T := T) m M × ℝ) :=
  {z | ∀ u : ℝ, F (complexReconstruct z.1.val u) = complexReconstruct z.1.val (u + z.2)}

theorem conjugacies_closed (F : (ℂ × ℂ) → ℂ × ℂ)
    (hF : ContinuousOn F (realBand m M)) :
    IsClosed (conjugacies (T := T) (m := m) (M := M) F) := by
  unfold conjugacies
  simp only [Set.setOf_forall]
  apply isClosed_iInter
  intro u
  have hleft : Continuous (fun z : regular (T := T) m M × ℝ =>
      complexReconstruct z.1.val u) :=
    complex_reconstruct_joint_continuous.comp (continuous_fst.prodMk continuous_const)
  have hright : Continuous (fun z : regular (T := T) m M × ℝ =>
      complexReconstruct z.1.val (u + z.2)) :=
    complex_reconstruct_joint_continuous.comp
      (continuous_fst.prodMk (continuous_const.add continuous_snd))
  exact isClosed_eq (hF.comp_continuous hleft (fun z => complex_reconstruct_band z.1 u)) hright

theorem closure_conjugacies (F : (ℂ × ℂ) → ℂ × ℂ)
    (hF : ContinuousOn F (realBand m M)) {A : Set (regular (T := T) m M × ℝ)}
    (hA : A ⊆ conjugacies F) : closure A ⊆ conjugacies F :=
  closure_minimal hA (conjugacies_closed F hF)

theorem compact_conjugacies (F : (ℂ × ℂ) → ℂ × ℂ)
    (hF : ContinuousOn F (realBand m M)) {Ω : Set ℝ} (hΩ : IsCompact Ω) :
    IsCompact ((Set.univ ×ˢ Ω) ∩ conjugacies (T := T) (m := m) (M := M) F) := by
  letI : CompactSpace (regular (T := T) m M) :=
    isCompact_iff_compactSpace.mp (regular_compact m M)
  exact (isCompact_univ.prod hΩ).inter_right (conjugacies_closed F hF)

end ABCFlow.NormalizedProfiles

