/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserConjugateIdentity
import ABCFlow.MoserCorrectionInverse

/-! Construct the actual nonlinear conjugate with the same quantitative inverse.
Every inverse application is inside its proved target; the mean drift remains. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological

theorem actual_conjugate {f g : (ℂ × ℂ) → ℂ}
    {ω γ ν y₀ r s t b a d α β Kf Kg C η ρ : ℝ} {P : Set ℂ} {κ : ℝ≥0}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hη : 0<η) (hball : Metric.closedBall (y₀ : ℂ) (b+η)⊆P)
    (hbound : correctionDerivativeBound Kf Kg C γ r s t η≤(κ : ℝ)) (hκ : κ<1)
    (ha : 0<a) (hd : 0<d) (hρ : 0≤ρ) (hρa : ρ≤t-a) (hρb : ρ≤b-d)
    (hdisp : max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)≤(1-(κ : ℝ))*ρ)
    (hα : 0<α) (hβ : 0<β) (hγ : γ≠0)
    (hangle : (α+uValue Kf Kg C γ r s t)+|γ| * (β+vValue Kf Kg C γ r s)+Kf≤a)
    (hradial : (β+vValue Kf Kg C γ r s)+Kg≤d) :
    ∃ e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ),
      (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap f g ω γ ∧
      e.source=polydomain t b (y₀ : ℂ) ∧
      e.target=changeMap f g ω γ '' polydomain t b (y₀ : ℂ) ∧
      polydomain a d (y₀ : ℂ)⊆e.target ∧ (0,(y₀ : ℂ))∈e.target ∧
      ContDiffOn ℂ 1 e e.source ∧ ContDiffOn ℂ 1 e.symm e.target ∧
      LipschitzOnWith ((1-κ)⁻¹) e.symm e.target ∧
      (∀ y∈e.target, ‖e.symm y-y‖≤max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)) ∧
      Set.MapsTo (conjugate e f g ν γ) (polydomain α β (y₀ : ℂ)) e.source ∧
      ContDiffOn ℂ 1 (conjugate e f g ν γ) (polydomain α β (y₀ : ℂ)) ∧
      (∀ p∈polydomain α β (y₀ : ℂ),
        changeMap f g ω γ (conjugate e f g ν γ p)=twistMap f g ν γ (changeMap f g ω γ p) ∧
        angularResidual (conjugate e f g ν γ) ν γ p=
          familyU f g ω γ (translate ω p)-familyU f g ω γ (conjugate e f g ν γ p)+
            f (changeMap f g ω γ p)-f p ∧
        radialResidual (conjugate e f g ν γ) p=
          familyV f g ω γ (translate ω p)-familyV f g ω γ (conjugate e f g ν γ p)+
            g (changeMap f g ω γ p)-g p+mean (fun z => g (z,p.2))) := by
  have hat : a≤t := by linarith
  have hdb : d≤b := by linarith
  have ht : 0<t := ha.trans_le hat
  have hb : 0<b := hd.trans_le hdb
  have hr := hs.trans hsr
  have hy₀ : (y₀ : ℂ)∈P := hball (Metric.mem_closedBall_self (by linarith))
  have hKf : 0≤Kf := (hf.slice hy₀).nonneg hr
  have hKg : 0≤Kg := (hg.slice hy₀).nonneg hr
  have hzero := correction_bounds (γ := γ) (hf.slice hy₀) (hg.slice hy₀) hc hs hts hsr hw₁ hw₂
    (z := 0) (by simpa using ht.le)
  have hBu : 0≤uValue Kf Kg C γ r s t := (norm_nonneg _).trans hzero.1
  have hBv : 0≤vValue Kf Kg C γ r s := (norm_nonneg _).trans hzero.2.1
  let A := α+uValue Kf Kg C γ r s t
  let B := β+vValue Kf Kg C γ r s
  have hαA : α≤A := by dsimp [A]; linarith
  have hβB : β≤B := by dsimp [B]; linarith
  have hB : 0≤B := (hβ.trans_le hβB).le
  have hAa : A≤a := by
    have hmul := mul_nonneg (abs_nonneg γ) hB
    change A+|γ| * B+Kf≤a at hangle
    linarith
  have hBd : B≤d := by
    change B+Kg≤d at hradial
    linarith
  have hAt := hAa.trans hat
  have hBb := hBd.trans hdb
  have hparam (p : ℂ × ℂ) (hp : p∈polydomain t b (y₀ : ℂ)) : p.2∈P :=
    moving_parameter_disk hball hp.2 (Metric.mem_closedBall_self hη.le)
  have hmidSource : polydomain A B (y₀ : ℂ)⊆polydomain t b (y₀ : ℂ) :=
    polydomain_mono hAt hBb
  have hinnerMid : polydomain α β (y₀ : ℂ)⊆polydomain A B (y₀ : ℂ) :=
    polydomain_mono hαA hβB
  have hinnerSource := hinnerMid.trans hmidSource
  have hmidOriginal : polydomain A B (y₀ : ℂ)⊆strip r×ˢP := by
    intro p hp
    exact ⟨lt_trans (hmidSource hp).1 (hts.trans hsr),hparam p (hmidSource hp)⟩
  have hshift : Set.MapsTo (changeMap f g ω γ) (polydomain α β (y₀ : ℂ))
      (polydomain A B (y₀ : ℂ)) := by
    apply displacement_mapsTo (H := correction f g ω γ)
    · intro p hp
      exact (correction_bounds (γ := γ) (hf.slice (hparam p (hinnerSource hp)))
        (hg.slice (hparam p (hinnerSource hp))) hc hs hts hsr hw₁ hw₂ (hinnerSource hp).1.le).1
    · intro p hp
      exact (correction_bounds (γ := γ) (hf.slice (hparam p (hinnerSource hp)))
        (hg.slice (hparam p (hinnerSource hp))) hc hs hts hsr hw₁ hw₂ (hinnerSource hp).1.le).2.1
  have htwist : Set.MapsTo (twistMap f g ν γ) (polydomain A B (y₀ : ℂ))
      (polydomain a d (y₀ : ℂ)) :=
    twistMap_mapsTo (fun p hp => hf.bound p.1 (hmidOriginal hp).1 p.2 (hmidOriginal hp).2)
      (fun p hp => hg.bound p.1 (hmidOriginal hp).1 p.2 (hmidOriginal hp).2) hangle hradial
  obtain ⟨e,he,hsource,htarget,hcover,hcenter,hE,hW,hLip,hDispl⟩ :=
    correction_inverse hf hg hP hc hs hts hsr hw₁ hw₂ hη hball hbound hκ ha hd hρ hρa hρb hdisp
  have hePoint (p : ℂ × ℂ) : e p=changeMap f g ω γ p := congrFun he p
  have hinnerE : polydomain α β (y₀ : ℂ)⊆e.source := by rw [hsource]; exact hinnerSource
  have hshiftE : Set.MapsTo e (polydomain α β (y₀ : ℂ)) (polydomain A B (y₀ : ℂ)) := by
    intro p hp
    rw [hePoint]
    exact hshift hp
  have htargetM : Set.MapsTo (fun p => twistMap f g ν γ (e p))
      (polydomain α β (y₀ : ℂ)) e.target := fun _ hp => hcover (htwist (hshiftE hp))
  have hNmap : Set.MapsTo (conjugate e f g ν γ) (polydomain α β (y₀ : ℂ)) e.source :=
    fun _ hp => e.map_target (htargetM hp)
  have hMreg := twistMap_contDiffOn (hf.regularity.mono hmidOriginal) (hg.regularity.mono hmidOriginal) ν γ
  have hNreg : ContDiffOn ℂ 1 (conjugate e f g ν γ) (polydomain α β (y₀ : ℂ)) :=
    hW.comp (hMreg.comp (hE.mono hinnerE) hshiftE) htargetM
  refine ⟨e,he,hsource,htarget,hcover,hcenter,hE,hW,hLip,hDispl,hNmap,hNreg,?_⟩
  intro p hp
  have hconj : changeMap f g ω γ (conjugate e f g ν γ p)=twistMap f g ν γ (changeMap f g ω γ p) := by
    calc
      _ = e (conjugate e f g ν γ p) := (hePoint _).symm
      _ = twistMap f g ν γ (e p) := e.right_inv (htargetM hp)
      _ = _ := congrArg (twistMap f g ν γ) (hePoint p)
  have hlin := correction_equations (hf.slice (hparam p (hinnerSource hp)))
    (hg.slice (hparam p (hinnerSource hp))) hc hs hsr hw₁ hγ p.1 (lt_trans (hinnerSource hp).1 hts)
  exact ⟨hconj,residual_eq_of_conjugacy hconj hlin.1 hlin.2⟩

end ABCFlow.Moser

