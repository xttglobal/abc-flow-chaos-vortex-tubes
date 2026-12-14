/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCorrectionReality
import ABCFlow.MoserResidualEstimate

/-! Deck equivariance of the same
inverse and conjugate, with source/target and original-map gates explicit. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological

theorem inverse_equivariance
    (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ)) (D : (ℂ × ℂ) → ℂ × ℂ)
    (hD : Set.MapsTo D e.source e.source)
    (heD : ∀ p∈e.source, e (D p)=D (e p)) {q : ℂ × ℂ} (hq : q∈e.target) :
    D q∈e.target ∧ e.symm (D q)=D (e.symm q) := by
  have hp := e.map_target hq
  have heq : e (D (e.symm q))=D q := by rw [heD _ hp,e.right_inv hq]
  have ht := e.map_source (hD hp)
  have hi := e.left_inv (hD hp)
  rw [heq] at ht hi
  exact ⟨ht,hi⟩

theorem correction_inverse_deck {f g : (ℂ × ℂ) → ℂ} {ω γ a b : ℝ} {c : ℂ}
    (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ))
    (he : (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap f g ω γ)
    (hsource : e.source=polydomain a b c) {q : ℂ × ℂ} (hq : q∈e.target) :
    translate (2*Real.pi) q∈e.target ∧
      e.symm (translate (2*Real.pi) q)=translate (2*Real.pi) (e.symm q) := by
  apply inverse_equivariance e (translate (2*Real.pi)) _ _ hq
  · intro p hp
    rw [hsource] at hp ⊢
    exact translate_mem_polydomain _ hp
  · intro p _
    simpa only [he] using changeMap_deck f g ω γ p

theorem twistMap_deck {f g : (ℂ × ℂ) → ℂ} {r Kf Kg ν γ : ℝ} {P : Set ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    {p : ℂ × ℂ} (hp : p∈strip r×ˢP) :
    twistMap f g ν γ (translate (2*Real.pi) p)=translate (2*Real.pi) (twistMap f g ν γ p) := by
  have hfper := hf.periodic p.2 hp.2 p.1 hp.1
  have hgper := hg.periodic p.2 hp.2 p.1 hp.1
  apply Prod.ext
  · change (p.1+((2*Real.pi : ℝ) : ℂ))+(ν : ℂ)+(γ : ℂ)*p.2+
      f (p.1+((2*Real.pi : ℝ) : ℂ),p.2)=
      (p.1+(ν : ℂ)+(γ : ℂ)*p.2+f p)+((2*Real.pi : ℝ) : ℂ)
    rw [hfper]
    ring
  · change p.2+g (p.1+((2*Real.pi : ℝ) : ℂ),p.2)=p.2+g p
    rw [hgper]

theorem conjugate_deck {f g : (ℂ × ℂ) → ℂ} {ω γ ν a b r Kf Kg : ℝ}
    {c : ℂ} {P : Set ℂ}
    (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ))
    (he : (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap f g ω γ)
    (hsource : e.source=polydomain a b c)
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    {p : ℂ × ℂ} (hEp : e p∈strip r×ˢP) (hTarget : twistMap f g ν γ (e p)∈e.target) :
    conjugate e f g ν γ (translate (2*Real.pi) p)=translate (2*Real.pi) (conjugate e f g ν γ p) := by
  have hdeck : e (translate (2*Real.pi) p)=translate (2*Real.pi) (e p) := by
    simpa only [he] using changeMap_deck f g ω γ p
  unfold conjugate
  rw [hdeck,twistMap_deck hf hg hEp]
  exact (correction_inverse_deck e he hsource hTarget).2

end ABCFlow.Moser

