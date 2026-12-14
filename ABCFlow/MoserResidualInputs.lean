/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserGeometricDrift

/-! The literal residuals are the next analytic input families. The original
frequency, offset and twist remain fixed; no affine recenter is implicit. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological RealPair

theorem twistMap_residuals (N : (ℂ × ℂ) → ℂ × ℂ) (ν γ : ℝ) :
    twistMap (angularResidual N ν γ) (radialResidual N) ν γ=N := by
  funext p
  apply Prod.ext <;> simp [twistMap,angularResidual,radialResidual]

theorem residual_contDiffOn {N : (ℂ × ℂ) → ℂ × ℂ} {S : Set (ℂ × ℂ)} {ν γ : ℝ}
    (hN : ContDiffOn ℂ 1 N S) :
    ContDiffOn ℂ 1 (angularResidual N ν γ) S ∧ ContDiffOn ℂ 1 (radialResidual N) S :=
  ⟨((hN.fst.sub contDiffOn_fst).sub contDiffOn_const).sub (contDiffOn_const.mul contDiffOn_snd),
    hN.snd.sub contDiffOn_snd⟩

theorem residual_deck {N : (ℂ × ℂ) → ℂ × ℂ} {ν γ τ : ℝ} {p : ℂ × ℂ}
    (hN : N (translate τ p)=translate τ (N p)) :
    angularResidual N ν γ (translate τ p)=angularResidual N ν γ p ∧
    radialResidual N (translate τ p)=radialResidual N p := by
  constructor
  · change (N (translate τ p)).1-(p.1+(τ : ℂ))-(ν : ℂ)-(γ : ℂ)*p.2=
      (N p).1-p.1-(ν : ℂ)-(γ : ℂ)*p.2
    rw [hN]
    change ((N p).1+(τ : ℂ))-(p.1+(τ : ℂ))-(ν : ℂ)-(γ : ℂ)*p.2=
      (N p).1-p.1-(ν : ℂ)-(γ : ℂ)*p.2
    ring
  · change (N (translate τ p)).2-p.2=(N p).2-p.2
    rw [hN]
    rfl

theorem residual_real {N : (ℂ × ℂ) → ℂ × ℂ} {S : Set (ℂ × ℂ)} {ν γ : ℝ}
    (hN : ∀ p∈S, imagPart p=0 → imagPart (N p)=0) :
    RealOn (angularResidual N ν γ) S ∧ RealOn (radialResidual N) S := by
  have hh (p : ℂ × ℂ) (hp : p∈S) (hpr : imagPart p=0) :
      (angularResidual N ν γ p).im=0 ∧ (radialResidual N p).im=0 := by
    have hpi := (imag_eq_zero_iff p).mp hpr
    have hNi := (imag_eq_zero_iff (N p)).mp (hN p hp hpr)
    simp [angularResidual,radialResidual,hpi.1,hpi.2,hNi.1,hNi.2]
  exact ⟨fun p hp hpr => (hh p hp hpr).1,fun p hp hpr => (hh p hp hpr).2⟩

theorem residual_families {N : (ℂ × ℂ) → ℂ × ℂ} {α ν γ Kf Kg : ℝ} {P : Set ℂ}
    (hN : ContDiffOn ℂ 1 N (strip α×ˢP))
    (hdeck : ∀ p∈strip α×ˢP, N (translate (2*Real.pi) p)=translate (2*Real.pi) (N p))
    (hb : ∀ p∈strip α×ˢP, ‖angularResidual N ν γ p‖≤Kf ∧ ‖radialResidual N p‖≤Kg) :
    StripFamily (angularResidual N ν γ) α Kf P ∧ StripFamily (radialResidual N) α Kg P := by
  have hreg := residual_contDiffOn (ν := ν) (γ := γ) hN
  constructor
  · refine ⟨hreg.1,?_,?_⟩
    · intro y hy z hz
      exact (residual_deck (ν := ν) (γ := γ) (hdeck (z,y) ⟨hz,hy⟩)).1
    · intro z hz y hy
      exact (hb (z,y) ⟨hz,hy⟩).1
  · refine ⟨hreg.2,?_,?_⟩
    · intro y hy z hz
      exact (residual_deck (ν := ν) (γ := γ) (hdeck (z,y) ⟨hz,hy⟩)).2
    · intro z hz y hy
      exact (hb (z,y) ⟨hz,hy⟩).2

theorem residual_next_inputs {N : (ℂ × ℂ) → ℂ × ℂ} {g : (ℂ × ℂ) → ℂ}
    {α β c ν γ Q : ℝ} (hα : 0<α) (hβ : 0<β)
    (hN : ContDiffOn ℂ 1 N (polydomain α β (c : ℂ)))
    (hdeck : ∀ p∈polydomain α β (c : ℂ), N (translate (2*Real.pi) p)=translate (2*Real.pi) (N p))
    (hreal : ∀ p∈polydomain α β (c : ℂ), imagPart p=0 → imagPart (N p)=0)
    (hres : ∀ p∈polydomain α β (c : ℂ),
      ‖driftResidual N ν γ (radialMeanAffine g (c : ℂ)) p‖≤Q)
    (hzero : ∀ y : ℝ, |y-c|<β → ∃ x : ℝ, radialResidual N ((x : ℂ),(y : ℂ))=0) :
    StripFamily (angularResidual N ν γ) α Q (Metric.ball (c : ℂ) β) ∧
    StripFamily (radialResidual N) α (4*Q) (Metric.ball (c : ℂ) β) ∧
    RealOn (angularResidual N ν γ) (polydomain α β (c : ℂ)) ∧
    RealOn (radialResidual N) (polydomain α β (c : ℂ)) ∧
    twistMap (angularResidual N ν γ) (radialResidual N) ν γ=N := by
  have hb (p : ℂ × ℂ) (hp : p∈polydomain α β (c : ℂ)) :
      ‖angularResidual N ν γ p‖≤Q ∧ ‖radialResidual N p‖≤4*Q :=
    ⟨(norm_fst_le (driftResidual N ν γ (radialMeanAffine g (c : ℂ)) p)).trans (hres p hp),
      (norm_snd_le _).trans (residual_bound_of_radial_zeros hα hβ hres hzero hp)⟩
  have hfam := residual_families hN hdeck hb
  have hr := residual_real (ν := ν) (γ := γ) hreal
  exact ⟨hfam.1,hfam.2,hr.1,hr.2,twistMap_residuals N ν γ⟩

end ABCFlow.Moser

