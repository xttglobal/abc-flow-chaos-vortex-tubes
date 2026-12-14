/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierReality
import ABCFlow.MoserMapDomains

/-! Actual correction reality and deck equivariance, derived from the same
Fourier integral coefficients and coupled correction formulas. -/
set_option autoImplicit false
noncomputable section
open scoped ComplexConjugate

namespace ABCFlow.Cohomological

theorem mean_conj {f : ℂ → ℂ}
    (hf : ∀ x∈Set.uIcc 0 (2*Real.pi), conj (f (x : ℂ))=f (x : ℂ)) :
    conj (mean f)=mean f := by
  simpa only [mean,neg_zero] using (fourierInputCoeff_conj hf 0).symm

theorem solve_conj {f : ℂ → ℂ}
    (hf : ∀ x∈Set.uIcc 0 (2*Real.pi), conj (f (x : ℂ))=f (x : ℂ))
    (ω : ℝ) (z : ℂ) : conj (solve f ω z)=solve f ω (conj z) :=
  actual_solution_conj hf ω z

theorem correction_reflection {f g : ℂ → ℂ}
    (hf : ∀ x∈Set.uIcc 0 (2*Real.pi), conj (f (x : ℂ))=f (x : ℂ))
    (hg : ∀ x∈Set.uIcc 0 (2*Real.pi), conj (g (x : ℂ))=g (x : ℂ))
    (ω γ : ℝ) (z : ℂ) :
    conj (correctionU f g ω γ z)=correctionU f g ω γ (conj z) ∧
    conj (correctionV f g ω γ z)=correctionV f g ω γ (conj z) := by
  have hG : ∀ x∈Set.uIcc 0 (2*Real.pi), conj (solve g ω (x : ℂ))=solve g ω (x : ℂ) := by
    intro x _
    simpa only [Complex.conj_ofReal] using solve_conj hg ω (x : ℂ)
  constructor
  · simp only [correctionU,map_add,map_mul,Complex.conj_ofReal,
      solve_conj hf,solve_conj hG]
  · simp only [correctionV,map_add,map_div₀,map_neg,Complex.conj_ofReal,
      mean_conj hf,solve_conj hg]

theorem family_correction_real {f g : (ℂ × ℂ) → ℂ} {y : ℝ}
    (hf : ∀ x∈Set.uIcc 0 (2*Real.pi), conj (f ((x : ℂ),(y : ℂ)))=f ((x : ℂ),(y : ℂ)))
    (hg : ∀ x∈Set.uIcc 0 (2*Real.pi), conj (g ((x : ℂ),(y : ℂ)))=g ((x : ℂ),(y : ℂ)))
    (ω γ x : ℝ) :
    (familyU f g ω γ ((x : ℂ),(y : ℂ))).im=0 ∧
    (familyV f g ω γ ((x : ℂ),(y : ℂ))).im=0 := by
  have hh := correction_reflection (f := fun z => f (z,(y : ℂ)))
    (g := fun z => g (z,(y : ℂ))) hf hg ω γ (x : ℂ)
  constructor
  · apply Complex.conj_eq_iff_im.mp
    simpa only [familyU,Complex.conj_ofReal] using hh.1
  · apply Complex.conj_eq_iff_im.mp
    simpa only [familyV,Complex.conj_ofReal] using hh.2

end ABCFlow.Cohomological

namespace ABCFlow.Moser
open Cohomological

theorem correction_deck (f g : (ℂ × ℂ) → ℂ) (ω γ : ℝ) (p : ℂ × ℂ) :
    correction f g ω γ (translate (2*Real.pi) p)=correction f g ω γ p := by
  have hh := correction_periodic (fun z => f (z,p.2)) (fun z => g (z,p.2)) ω γ
  exact Prod.ext (hh.1 p.1) (hh.2 p.1)

theorem changeMap_deck (f g : (ℂ × ℂ) → ℂ) (ω γ : ℝ) (p : ℂ × ℂ) :
    changeMap f g ω γ (translate (2*Real.pi) p)=translate (2*Real.pi) (changeMap f g ω γ p) := by
  simp only [changeMap,correction_deck]
  ext <;> simp [translate] <;> ring

end ABCFlow.Moser

