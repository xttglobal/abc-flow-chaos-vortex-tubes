/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserConjugateIdentity

/-! Pointwise pre-intersection estimate. All Lipschitz domain memberships
and the frequency-center relation are explicit. This is a conditional helper. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological

def perturbation (f g : (ℂ × ℂ) → ℂ) (p : ℂ × ℂ) : ℂ × ℂ := (f p,g p)

def driftResidual (N : (ℂ × ℂ) → ℂ × ℂ) (ν γ : ℝ) (h : ℂ → ℂ)
    (p : ℂ × ℂ) : ℂ × ℂ := (angularResidual N ν γ p,radialResidual N p-h p.2)

theorem translate_mem_polydomain {a b : ℝ} {c : ℂ} {p : ℂ × ℂ}
    (ω : ℝ) (hp : p∈polydomain a b c) : translate ω p∈polydomain a b c := by
  refine ⟨?_,hp.2⟩
  simpa [translate,strip] using hp.1

theorem displacement_bound {N : (ℂ × ℂ) → ℂ × ℂ} {h : ℂ → ℂ}
    {p : ℂ × ℂ} {ω ν γ c b Hm : ℝ}
    (hω : ω=ν+γ*c) (hb : ‖p.2-(c : ℂ)‖≤b) (hh : ‖h p.2‖≤Hm) :
    ‖N p-translate ω p‖≤|γ| * b+‖driftResidual N ν γ h p‖+Hm := by
  have he : N p-translate ω p=
      ((γ : ℂ)*(p.2-(c : ℂ)),0)+driftResidual N ν γ h p+(0,h p.2) := by
    ext <;> simp [translate,driftResidual,angularResidual,radialResidual,hω] <;> ring
  have hs : ‖(((γ : ℂ)*(p.2-(c : ℂ)),0) : ℂ × ℂ)‖≤|γ| * b := by
    rw [Prod.norm_def,norm_zero,max_eq_left (norm_nonneg _)]
    rw [norm_mul,Complex.norm_real,Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_left hb (abs_nonneg γ)
  have hh' : ‖((0,h p.2) : ℂ × ℂ)‖≤Hm := by simpa using hh
  rw [he]
  exact (norm_add_le _ _).trans (add_le_add
    ((norm_add_le _ _).trans (add_le_add hs (le_refl _))) hh')

theorem preintersection_bound {f g : (ℂ × ℂ) → ℂ} {N : (ℂ × ℂ) → ℂ × ℂ}
    {h : ℂ → ℂ} {p : ℂ × ℂ} {S V : Set (ℂ × ℂ)}
    {ω ν γ c b B Hm Em : ℝ} {κ ℓ : ℝ≥0}
    (hω : ω=ν+γ*c) (hκ : κ<1)
    (hH : LipschitzOnWith κ (correction f g ω γ) S)
    (hF : LipschitzOnWith ℓ (perturbation f g) V)
    (hT : translate ω p∈S) (hN : N p∈S)
    (hp : p∈V) (hU : changeMap f g ω γ p∈V)
    (hb : ‖p.2-(c : ℂ)‖≤b) (hB : ‖correction f g ω γ p‖≤B)
    (hh : ‖h p.2‖≤Hm) (hm : ‖mean (fun z => g (z,p.2))-h p.2‖≤Em)
    (hresU : angularResidual N ν γ p=familyU f g ω γ (translate ω p)-familyU f g ω γ (N p)+
      f (changeMap f g ω γ p)-f p)
    (hresV : radialResidual N p=familyV f g ω γ (translate ω p)-familyV f g ω γ (N p)+
      g (changeMap f g ω γ p)-g p+mean (fun z => g (z,p.2))) :
    ‖driftResidual N ν γ h p‖≤
      ((κ : ℝ)*(|γ| * b+Hm)+(ℓ : ℝ)*B+Em)/(1-(κ : ℝ)) := by
  have he : driftResidual N ν γ h p=
      correction f g ω γ (translate ω p)-correction f g ω γ (N p)+
      (perturbation f g (changeMap f g ω γ p)-perturbation f g p)+
      (0,mean (fun z => g (z,p.2))-h p.2) := by
    ext
    · change angularResidual N ν γ p=_
      rw [hresU]
      simp [correction,perturbation]
      ring
    · change radialResidual N p-h p.2=_
      rw [hresV]
      simp [correction,perturbation]
      ring
  have hdiff := (lipschitzOnWith_iff_norm_sub_le.mp hH hT hN)
  rw [norm_sub_rev (translate ω p) (N p)] at hdiff
  have hD := hdiff.trans (mul_le_mul_of_nonneg_left (displacement_bound hω hb hh) κ.coe_nonneg)
  have hUF : ‖perturbation f g (changeMap f g ω γ p)-perturbation f g p‖≤(ℓ : ℝ)*B := by
    apply (lipschitzOnWith_iff_norm_sub_le.mp hF hU hp).trans
    have heU : changeMap f g ω γ p-p=correction f g ω γ p := by
      unfold changeMap
      abel
    rw [heU]
    exact mul_le_mul_of_nonneg_left hB ℓ.coe_nonneg
  have hmean : ‖((0,mean (fun z => g (z,p.2))-h p.2) : ℂ × ℂ)‖≤Em := by simpa using hm
  have hineq : ‖driftResidual N ν γ h p‖≤
      (κ : ℝ)*(|γ| * b+‖driftResidual N ν γ h p‖+Hm)+(ℓ : ℝ)*B+Em := by
    calc
      _ = _ := congrArg norm he
      _ ≤ _ := (norm_add_le _ _).trans (add_le_add
        ((norm_add_le _ _).trans (add_le_add hD hUF)) hmean)
  have hkreal : (κ : ℝ)<1 := hκ
  apply (le_div_iff₀ (sub_pos.mpr hkreal)).mpr
  nlinarith [hineq]

end ABCFlow.Moser

