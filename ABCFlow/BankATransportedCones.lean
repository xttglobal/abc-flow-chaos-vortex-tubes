/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankATransportedArgument

/-! Exact cone and transverse-plane conclusions for actual transported
covectors on the complete short representative. Initial cone membership
and annihilation at the initial chart points are explicit geometric inputs;
neither an angle function nor an adjoint solution is assumed. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.BankATransportedCones
open BankA AdjointFlowNormals BankATransportedArgument

def betaCone : Set ℝ := Set.Icc (Real.pi/4-Real.pi/6) (Real.pi/4+Real.pi/6)
def alphaCone : Set ℝ := Set.Icc (-Real.pi/4-Real.pi/6) (-Real.pi/4+Real.pi/6)
def phase (ℓ : Space →L[ℝ] ℝ) : ℝ :=
  Complex.arg ((row ℓ 0 : ℂ) + (row ℓ 1 : ℂ) * Complex.I)
def polarNormal (p : ℝ) : Space := ![Real.cos p,Real.sin p,Real.cos p]

theorem normalPlane_smul {r : ℝ} (hr : r ≠ 0) (n : Space) :
    normalPlane (r • n) = normalPlane n := by
  ext v
  change normalPair (r • n) v = 0 ↔ normalPair n v = 0
  simp only [normalPair,Pi.smul_apply,smul_eq_mul,mul_assoc,← Finset.mul_sum]
  exact mul_eq_zero.trans (by simp [hr])

theorem short_beta_plane {a b : ℝ} (hab : a ≤ b) {ℓ : Space →L[ℝ] ℝ}
    (hℓ : ℓ ≠ 0) (hf : ℓ (field (trajectory (-1) a)) = 0)
    (hphase : phase ℓ ∈ betaCone) :
    ∃ p ∈ betaCone, normalPlane (normal (-1) a b ℓ) = normalPlane (polarNormal p) := by
  obtain ⟨ψ,ρ,hψ,_,_,hρ,hrep,hd⟩ := exists_actual_projective_argument (by norm_num) a hℓ hf
  have hi : ψ a ∈ betaCone := by simpa only [hψ,phase] using hphase
  have hc := short_beta_cone_invariant
    (fun t (_ : t ∈ Set.Icc a b) => (short_parameter_mem t).imp le_of_lt le_of_lt)
    (fun t _ => hd t) hi
  refine ⟨ψ b,hc ⟨hab,le_rfl⟩,?_⟩
  rw [hrep b,normalPlane_smul (hρ b).ne']
  rfl

theorem short_alpha_plane {a b : ℝ} (hba : b ≤ a) {ℓ : Space →L[ℝ] ℝ}
    (hℓ : ℓ ≠ 0) (hf : ℓ (field (trajectory (-1) a)) = 0)
    (hphase : phase ℓ ∈ alphaCone) :
    ∃ p ∈ alphaCone, normalPlane (normal (-1) a b ℓ) = normalPlane (polarNormal p) := by
  obtain ⟨ψ,ρ,hψ,_,_,hρ,hrep,hd⟩ := exists_actual_projective_argument (by norm_num) a hℓ hf
  have hi : (fun t => ψ (-t)) (-a) ∈ alphaCone := by
    simpa only [neg_neg,hψ,phase] using hphase
  have hdrev (t : ℝ) : HasDerivAt (fun r => ψ (-r))
      (-projectiveField (parameter (-1) (-t)) (ψ (-t))) t := by
    simpa only [Function.comp_def,neg_one_smul] using (hd (-t)).scomp t (hasDerivAt_neg t)
  have hc := short_alpha_cone_invariant
    (fun t (_ : t ∈ Set.Icc (-a) (-b)) => (short_parameter_mem (-t)).imp le_of_lt le_of_lt)
    (fun t _ => hdrev t) hi
  have hb : ψ b ∈ alphaCone := by
    simpa only [neg_neg,alphaCone] using hc ⟨neg_le_neg hba,le_rfl⟩
  refine ⟨ψ b,hb,?_⟩
  rw [hrep b,normalPlane_smul (hρ b).ne']
  rfl

/-- Actual transported annihilator planes meet transversely at the same
physical point; endpoint angle hypotheses remain explicit here. -/
theorem short_transported_planes_sup {a b c : ℝ} (hab : a ≤ b) (hbc : b ≤ c)
    {ℓβ ℓα : Space →L[ℝ] ℝ}
    (hβ : ℓβ ≠ 0) (hα : ℓα ≠ 0)
    (hfβ : ℓβ (field (trajectory (-1) a)) = 0)
    (hfα : ℓα (field (trajectory (-1) c)) = 0)
    (hpβ : phase ℓβ ∈ betaCone) (hpα : phase ℓα ∈ alphaCone) :
    normalPlane (normal (-1) a b ℓβ) ⊔ normalPlane (normal (-1) c b ℓα) = ⊤ := by
  obtain ⟨p,hp,hep⟩ := short_beta_plane hab hβ hfβ hpβ
  obtain ⟨q,hq,heq⟩ := short_alpha_plane hbc hα hfα hpα
  rw [hep,heq]
  exact short_cone_normalPlanes_sup hp hq

end ABCFlow.BankATransportedCones
