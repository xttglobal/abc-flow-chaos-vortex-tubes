/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCorrectionReality
import ABCFlow.NearIdentityRealInverse
import ABCFlow.MoserConjugateIdentity

/-! Real-point preservation for the actual change map, twist map and same
inverse. Original real input values and every evaluation domain are explicit. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal ComplexConjugate

namespace ABCFlow.RealPair

theorem imag_eq_zero_iff (p : ℂ × ℂ) : imagPart p=0 ↔ p.1.im=0 ∧ p.2.im=0 := by
  constructor
  · intro hp
    exact ⟨by simpa [imagPart,realPart] using congrArg (fun q : ℂ × ℂ => q.1.im) hp,
      by simpa [imagPart,realPart] using congrArg (fun q : ℂ × ℂ => q.2.im) hp⟩
  · rintro ⟨h₁,h₂⟩
    apply Prod.ext <;> apply Complex.ext <;> simp [imagPart,realPart,h₁,h₂]

theorem eq_realPart {p : ℂ × ℂ} (hp : imagPart p=0) : p=realPart p := sub_eq_zero.mp hp

theorem real_point (x y : ℝ) : imagPart ((x : ℂ),(y : ℂ))=0 := by
  rw [imag_eq_zero_iff]
  simp

end ABCFlow.RealPair

namespace ABCFlow.Moser
open Cohomological RealPair

def RealOn (f : (ℂ × ℂ) → ℂ) (S : Set (ℂ × ℂ)) : Prop :=
  ∀ p∈S, imagPart p=0 → (f p).im=0

theorem correction_real {f g : (ℂ × ℂ) → ℂ} {r ω γ : ℝ} {P : Set ℂ}
    (hf : RealOn f (strip r×ˢP)) (hg : RealOn g (strip r×ˢP)) (hr : 0<r)
    {p : ℂ × ℂ} (hy : p.2∈P) (hp : imagPart p=0) : imagPart (correction f g ω γ p)=0 := by
  have he := eq_realPart hp
  have hy' : (p.2.re : ℂ)∈P := by
    have hh : p.2=(p.2.re : ℂ) := congrArg Prod.snd he
    rw [← hh]
    exact hy
  have htrace (F : (ℂ × ℂ) → ℂ) (hF : RealOn F (strip r×ˢP)) :
      ∀ x∈Set.uIcc 0 (2*Real.pi), conj (F ((x : ℂ),(p.2.re : ℂ)))=F ((x : ℂ),(p.2.re : ℂ)) := by
    intro x _
    apply Complex.conj_eq_iff_im.mpr
    exact hF _ ⟨by simpa [strip] using hr,hy'⟩ (real_point _ _)
  have hh := family_correction_real (htrace f hf) (htrace g hg) ω γ p.1.re
  have hh' : imagPart (correction f g ω γ (RealPair.realPart p))=0 :=
    (imag_eq_zero_iff _).mpr hh
  simpa only [← he] using hh'

theorem changeMap_real {f g : (ℂ × ℂ) → ℂ} {r ω γ : ℝ} {P : Set ℂ}
    (hf : RealOn f (strip r×ˢP)) (hg : RealOn g (strip r×ˢP)) (hr : 0<r)
    {p : ℂ × ℂ} (hy : p.2∈P) (hp : imagPart p=0) : imagPart (changeMap f g ω γ p)=0 := by
  rw [changeMap,imag_add,hp,correction_real hf hg hr hy hp,zero_add]

theorem twistMap_real {f g : (ℂ × ℂ) → ℂ} {S : Set (ℂ × ℂ)} {ν γ : ℝ}
    (hf : RealOn f S) (hg : RealOn g S) {p : ℂ × ℂ}
    (hS : p∈S) (hp : imagPart p=0) : imagPart (twistMap f g ν γ p)=0 := by
  have hcoords := (imag_eq_zero_iff p).mp hp
  rw [imag_eq_zero_iff]
  simp [twistMap,hcoords.1,hcoords.2,hf p hS hp,hg p hS hp]

theorem correction_inverse_real {f g : (ℂ × ℂ) → ℂ}
    {ω γ r s t b c Kf Kg C η : ℝ} {P : Set ℂ} {κ : ℝ≥0}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hfr : RealOn f (strip r×ˢP)) (hgr : RealOn g (strip r×ˢP))
    (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hη : 0<η) (hball : Metric.closedBall (c : ℂ) (b+η)⊆P)
    (hbound : correctionDerivativeBound Kf Kg C γ r s t η≤(κ : ℝ)) (hκ : κ<1)
    (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ))
    (he : (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap f g ω γ)
    (hsource : e.source=polydomain t b (c : ℂ))
    {q : ℂ × ℂ} (hq : q∈e.target) (hqr : imagPart q=0) : imagPart (e.symm q)=0 := by
  apply RealPair.inverse_real e (fun p _ => congrFun he p) _ _ hκ _ hq hqr
  · intro p hp
    rw [hsource] at hp ⊢
    exact realPart_mem_polydomain hp
  · rw [hsource]
    exact correction_lipschitz hf hg hP hc hs hts hsr hw₁ hw₂ hη hball hbound
  · intro p hp hpr
    rw [hsource] at hp
    exact correction_real hfr hgr (hs.trans hsr)
      (moving_parameter_disk hball hp.2 (Metric.mem_closedBall_self hη.le)) hpr

theorem conjugate_real {f g : (ℂ × ℂ) → ℂ}
    {ω γ ν r s t b c Kf Kg C η : ℝ} {P : Set ℂ} {κ : ℝ≥0}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hfr : RealOn f (strip r×ˢP)) (hgr : RealOn g (strip r×ˢP))
    (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hη : 0<η) (hball : Metric.closedBall (c : ℂ) (b+η)⊆P)
    (hbound : correctionDerivativeBound Kf Kg C γ r s t η≤(κ : ℝ)) (hκ : κ<1)
    (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ))
    (he : (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap f g ω γ)
    (hsource : e.source=polydomain t b (c : ℂ))
    {p : ℂ × ℂ} (hp : p∈e.source) (hpr : imagPart p=0)
    (hEp : e p∈strip r×ˢP) (hTarget : twistMap f g ν γ (e p)∈e.target) :
    imagPart (conjugate e f g ν γ p)=0 := by
  have hp' : p∈polydomain t b (c : ℂ) := by rwa [← hsource]
  have hy : p.2∈P := moving_parameter_disk hball hp'.2 (Metric.mem_closedBall_self hη.le)
  have hEreal : imagPart (e p)=0 := by
    rw [congrFun he p]
    exact changeMap_real hfr hgr (hs.trans hsr) hy hpr
  exact correction_inverse_real hf hg hfr hgr hP hc hs hts hsr hw₁ hw₂ hη hball hbound hκ
    e he hsource hTarget (twistMap_real hfr hgr hEp hEreal)

end ABCFlow.Moser

