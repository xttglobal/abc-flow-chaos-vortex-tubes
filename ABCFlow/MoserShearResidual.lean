/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserShearGeometry

/-! Shear-split residual absorption. Only the remaining nonlinear displacement
is charged to the full correction Lipschitz constant. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological

theorem preintersection_shear_bound {f g : (ℂ × ℂ) → ℂ} {N : (ℂ × ℂ) → ℂ × ℂ}
    {h : ℂ → ℂ} {p : ℂ × ℂ} {S V : Set (ℂ × ℂ)}
    {ω ν γ B Hm Em Ash : ℝ} {κ ℓ : ℝ≥0}
    (hκ : κ<1) (hH : LipschitzOnWith κ (correction f g ω γ) S)
    (hF : LipschitzOnWith ℓ (perturbation f g) V)
    (hA : shearMap ν γ p∈S) (hN : N p∈S)
    (hp : p∈V) (hU : changeMap f g ω γ p∈V)
    (hB : ‖correction f g ω γ p‖≤B) (hh : ‖h p.2‖≤Hm)
    (hm : ‖mean (fun z => g (z,p.2))-h p.2‖≤Em)
    (hShear : ‖correction f g ω γ (translate ω p)-correction f g ω γ (shearMap ν γ p)‖≤Ash)
    (hresU : angularResidual N ν γ p=familyU f g ω γ (translate ω p)-familyU f g ω γ (N p)+
      f (changeMap f g ω γ p)-f p)
    (hresV : radialResidual N p=familyV f g ω γ (translate ω p)-familyV f g ω γ (N p)+
      g (changeMap f g ω γ p)-g p+mean (fun z => g (z,p.2))) :
    ‖driftResidual N ν γ h p‖≤(Ash+(κ : ℝ)*Hm+(ℓ : ℝ)*B+Em)/(1-(κ : ℝ)) := by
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
  have hdiff := lipschitzOnWith_iff_norm_sub_le.mp hH hA hN
  rw [norm_sub_rev (shearMap ν γ p) (N p)] at hdiff
  have hAN := hdiff.trans
    (mul_le_mul_of_nonneg_left (shear_residual_displacement hh) κ.coe_nonneg)
  have hD : ‖correction f g ω γ (translate ω p)-correction f g ω γ (N p)‖≤
      Ash+(κ : ℝ)*(‖driftResidual N ν γ h p‖+Hm) := by
    simpa only [sub_add_sub_cancel] using
      (norm_add_le (correction f g ω γ (translate ω p)-correction f g ω γ (shearMap ν γ p))
        (correction f g ω γ (shearMap ν γ p)-correction f g ω γ (N p))).trans
        (add_le_add hShear hAN)
  have hUF : ‖perturbation f g (changeMap f g ω γ p)-perturbation f g p‖≤(ℓ : ℝ)*B := by
    apply (lipschitzOnWith_iff_norm_sub_le.mp hF hU hp).trans
    have hchange : changeMap f g ω γ p-p=correction f g ω γ p := by unfold changeMap; abel
    rw [hchange]
    exact mul_le_mul_of_nonneg_left hB ℓ.coe_nonneg
  have hmean : ‖((0,mean (fun z => g (z,p.2))-h p.2) : ℂ × ℂ)‖≤Em := by simpa using hm
  have hineq : ‖driftResidual N ν γ h p‖≤
      Ash+(κ : ℝ)*(‖driftResidual N ν γ h p‖+Hm)+(ℓ : ℝ)*B+Em := by
    calc
      _ = _ := congrArg norm he
      _ ≤ _ := (norm_add_le _ _).trans (add_le_add
        ((norm_add_le _ _).trans (add_le_add hD hUF)) hmean)
  have hkreal : (κ : ℝ)<1 := hκ
  apply (le_div_iff₀ (sub_pos.mpr hkreal)).mpr
  nlinarith [hineq]

end ABCFlow.Moser

