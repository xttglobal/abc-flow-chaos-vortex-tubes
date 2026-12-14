/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AdjointFlowNormals
import ABCFlow.BankAGlobalArgument
import ABCFlow.BankACompleteTrajectories

/-! Actual transported manifold-normal candidates along the complete Bank A
representatives have a constructed global projective angle. The only initial
covector conditions are nonzero and annihilation of the actual vector field;
the adjoint equation, reduced plane and angle are conclusions. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.BankATransportedArgument
open BankA AdjointFlowNormals

/-- This elementary identity is kept in the small flow dependency closure;
the section-return certificate is not needed to differentiate the flow law. -/
theorem flowDerivative_field (t : ℝ) (x : Space) :
    flowDerivative t x (field x) = field (coverFlow t x) := by
  have hzero : HasDerivAt (fun s => coverFlow s x) (field x) 0 := by
    simpa using coverFlow_hasDerivAt x 0
  have hf : HasFDerivAt (coverFlow t) (flowDerivative t x) (coverFlow 0 x) := by
    simpa only [Flow.map_zero,flowDerivative] using! (coverFlow_differentiable t x).hasFDerivAt
  have hcomp := hf.comp_hasDerivAt (f := fun s : ℝ => coverFlow s x) 0 hzero
  have hshift := (coverFlow_hasDerivAt x (0+t)).scomp (h := fun s : ℝ => s+t)
    0 ((hasDerivAt_id 0).add_const t)
  have he : (fun s : ℝ => coverFlow (s+t) x) =
      (fun s => coverFlow t (coverFlow s x)) := by
    funext s
    rw [add_comm,Flow.map_add]
  have hshift' : HasDerivAt (fun s => coverFlow t (coverFlow s x))
      (field (coverFlow t x)) 0 := by
    simpa only [zero_add,one_smul,Function.comp_def,he] using hshift
  exact hcomp.unique hshift'

theorem parameter_speed_ne_zero {ε : ℝ} (hε : ε ≠ 0) (t : ℝ) :
    speed (parameter ε t) ≠ 0 := by
  have he := (((hasDerivAt_id t).const_mul (-rate)).exp.const_mul ε).sub_const 1
  have hd : HasDerivAt (parameter ε)
      (2 * (1 / (1 + (ε * Real.exp (-rate * t) - 1)^2) *
        (ε * (Real.exp (-rate * t) * (-rate))))) t := by
    convert! (he.arctan.const_mul 2).const_add Real.pi using 1 <;> simp [parameter]
  have hden : 1 + (ε * Real.exp (-rate * t) - 1)^2 ≠ 0 := ne_of_gt (by positivity)
  have hval : 2 * (1 / (1 + (ε * Real.exp (-rate * t) - 1)^2) *
      (ε * (Real.exp (-rate * t) * (-rate)))) ≠ 0 :=
    mul_ne_zero (by norm_num) (mul_ne_zero (one_div_ne_zero hden)
      (mul_ne_zero hε (mul_ne_zero (Real.exp_ne_zero _) (neg_ne_zero.mpr rate_pos.ne'))))
  rw [← hd.unique (parameter_hasDerivAt ε t)]
  exact hval

theorem transport_annihilates_field (t : ℝ) (x : Space) {ℓ : Space →L[ℝ] ℝ}
    (hℓ : ℓ (field x) = 0) : transport t x ℓ (field (coverFlow t x)) = 0 := by
  rw [← flowDerivative_field,transport_pairing]
  exact hℓ

theorem row_reduced {s : ℝ} {ℓ : Space →L[ℝ] ℝ}
    (hs : speed s ≠ 0) (hℓ : ℓ (field (arc s)) = 0) : row ℓ 2 = row ℓ 0 := by
  have h := row_pairing ℓ (field (arc s))
  rw [hℓ,field_arc] at h
  simp [normalPair,direction,Fin.sum_univ_succ] at h
  have hz : speed s * (row ℓ 0 - row ℓ 2) = 0 := by
    nlinarith only [h]
  exact (sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left hs)).symm

/-- The complete covector transport along either explicit heteroclinic
representative, based at any physical time on that same representative. -/
def normal (ε a t : ℝ) (ℓ : Space →L[ℝ] ℝ) : Space :=
  row (transport (t-a) (trajectory ε a) ℓ)

theorem flow_shift (ε a t : ℝ) :
    coverFlow (t-a) (trajectory ε a) = trajectory ε t := by
  rw [trajectory_eq_coverFlow ε a,← Flow.map_add,sub_add_cancel,← trajectory_eq_coverFlow]

theorem normal_hasDerivAt (ε a t : ℝ) (ℓ : Space →L[ℝ] ℝ) :
    HasDerivAt (fun r => normal ε a r ℓ)
      (normalField (arc (parameter ε t)) (normal ε a t ℓ)) t := by
  have h := (actual_normal_ode (trajectory ε a) ℓ (t-a)).comp_sub_const t a
  rw [flow_shift] at h
  exact h

theorem normal_reduced {ε : ℝ} (hε : ε ≠ 0) (a t : ℝ)
    {ℓ : Space →L[ℝ] ℝ} (hf : ℓ (field (trajectory ε a)) = 0) :
    normal ε a t ℓ 2 = normal ε a t ℓ 0 := by
  apply row_reduced (parameter_speed_ne_zero hε t)
  have h := transport_annihilates_field (t-a) (trajectory ε a) hf
  rw [flow_shift] at h
  exact h

theorem exists_actual_projective_argument {ε : ℝ} (hε : ε ≠ 0) (a : ℝ)
    {ℓ : Space →L[ℝ] ℝ} (hℓ : ℓ ≠ 0) (hf : ℓ (field (trajectory ε a)) = 0) :
    ∃ ψ ρ : ℝ → ℝ,
      ψ a = Complex.arg ((row ℓ 0 : ℂ) + (row ℓ 1 : ℂ) * Complex.I) ∧
      Continuous ψ ∧ Continuous ρ ∧ (∀ t, 0 < ρ t) ∧
      (∀ t, normal ε a t ℓ = ρ t • ![Real.cos (ψ t),Real.sin (ψ t),Real.cos (ψ t)]) ∧
      ∀ t, HasDerivAt ψ (projectiveField (parameter ε t) (ψ t)) t := by
  have hn (t : ℝ) : normal ε a t ℓ ≠ 0 :=
    actual_normal_nonzero (trajectory ε a) hℓ (t-a)
  obtain ⟨ψ,ρ,hψ,hc,hr,hpos,hrep,hd⟩ := BankAGlobalArgument.exists_projective_argument
    (fun t => normal_hasDerivAt ε a t ℓ) hn (normal_reduced hε a · hf) a
  refine ⟨ψ,ρ,?_,hc,hr,hpos,hrep,hd⟩
  simpa [normal,transport,backwardDerivative,flowDerivative_zero] using hψ

end ABCFlow.BankATransportedArgument
