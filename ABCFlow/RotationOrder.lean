/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationAverage
import Mathlib.Tactic.Linarith

/-! Order and strict order of exact real frequencies from periodic averaging.
Only continuous order-isomorphism conjugacies are needed, including at limits. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory

namespace ABCFlow.RotationAverage

theorem periodic_integral_pos {f : ℝ → ℝ} {T : ℝ} (hT : 0<T)
    (hf : Continuous f) (hp : Function.Periodic f T) (hn : ∀ u, 0≤f u)
    (hpos : ∃ u, 0<f u) : 0<∫ u in 0..T, f u := by
  obtain ⟨u,hu⟩ := hpos
  have hh : 0<∫ v in u..u+T, f v := intervalIntegral.integral_pos
    (by linarith) hf.continuousOn (fun v _ => hn v)
    ⟨u,⟨le_rfl,by linarith⟩,hu⟩
  have he := hp.intervalIntegral_add_eq u 0
  simpa only [he,zero_add] using hh

theorem conjugacy_difference_regularity (h₁ h₂ : ℝ ≃o ℝ) {T ω₁ ω₂ : ℝ}
    {F₁ F₂ : ℝ → ℝ}
    (hdeck₁ : ∀ u, h₁ (u+T)=h₁ u+T) (hdeck₂ : ∀ u, h₂ (u+T)=h₂ u+T)
    (hc₁ : ∀ u, F₁ (h₁ u)=h₁ (u+ω₁)) (hc₂ : ∀ u, F₂ (h₂ u)=h₂ (u+ω₂)) :
    Continuous (fun u => h₁.symm (F₂ (h₂ u))-h₁.symm (F₁ (h₂ u))) ∧
    Function.Periodic (fun u => h₁.symm (F₂ (h₂ u))-h₁.symm (F₁ (h₂ u))) T := by
  let q : ℝ → ℝ := fun u => h₁.symm (h₂ u)
  have hq : Continuous q := h₁.symm.continuous.comp h₂.continuous
  have hqdeck (u : ℝ) : q (u+T)=q u+T := by
    dsimp [q]
    rw [hdeck₂,inverse_deck h₁ hdeck₁]
  have hfirst (θ : ℝ) : h₁.symm (F₁ θ)=h₁.symm θ+ω₁ := by
    have hh := hc₁ (h₁.symm θ)
    rw [h₁.apply_symm_apply] at hh
    rw [hh,h₁.symm_apply_apply]
  have he : (fun u => h₁.symm (F₂ (h₂ u))-h₁.symm (F₁ (h₂ u)))=
      (fun u => q (u+ω₂)-q u-ω₁) := by
    funext u
    rw [hc₂,hfirst]
    dsimp [q]
    ring
  rw [he]
  constructor
  · exact ((hq.comp (continuous_id.add continuous_const)).sub hq).sub continuous_const
  · intro u
    change q (u+T+ω₂)-q (u+T)-ω₁=q (u+ω₂)-q u-ω₁
    have ha : u+T+ω₂=(u+ω₂)+T := by ring
    rw [ha,hqdeck,hqdeck]
    ring

theorem ordered_frequency_le (h₁ h₂ : ℝ ≃o ℝ) {T ω₁ ω₂ : ℝ}
    {F₁ F₂ : ℝ → ℝ} (hT : 0<T)
    (hdeck₁ : ∀ u, h₁ (u+T)=h₁ u+T) (hdeck₂ : ∀ u, h₂ (u+T)=h₂ u+T)
    (hc₁ : ∀ u, F₁ (h₁ u)=h₁ (u+ω₁)) (hc₂ : ∀ u, F₂ (h₂ u)=h₂ (u+ω₂))
    (hF : ∀ θ, F₁ θ≤F₂ θ) : ω₁≤ω₂ := by
  have hn (u : ℝ) : 0≤h₁.symm (F₂ (h₂ u))-h₁.symm (F₁ (h₂ u)) :=
    sub_nonneg.mpr (h₁.symm.monotone (hF _))
  have hh := intervalIntegral.integral_nonneg_of_forall (μ := volume) hT.le hn
  rw [conjugacy_difference_integral h₁ h₂ hdeck₁ hdeck₂ hc₁ hc₂] at hh
  nlinarith

theorem strict_ordered_frequency_lt (h₁ h₂ : ℝ ≃o ℝ) {T ω₁ ω₂ : ℝ}
    {F₁ F₂ : ℝ → ℝ} (hT : 0<T)
    (hdeck₁ : ∀ u, h₁ (u+T)=h₁ u+T) (hdeck₂ : ∀ u, h₂ (u+T)=h₂ u+T)
    (hc₁ : ∀ u, F₁ (h₁ u)=h₁ (u+ω₁)) (hc₂ : ∀ u, F₂ (h₂ u)=h₂ (u+ω₂))
    (hF : ∀ θ, F₁ θ≤F₂ θ) (hstrict : ∃ θ, F₁ θ<F₂ θ) : ω₁<ω₂ := by
  obtain ⟨hc,hp⟩ := conjugacy_difference_regularity h₁ h₂ hdeck₁ hdeck₂ hc₁ hc₂
  have hn (u : ℝ) : 0≤h₁.symm (F₂ (h₂ u))-h₁.symm (F₁ (h₂ u)) :=
    sub_nonneg.mpr (h₁.symm.monotone (hF _))
  obtain ⟨θ,hθ⟩ := hstrict
  have hpos : ∃ u, 0<h₁.symm (F₂ (h₂ u))-h₁.symm (F₁ (h₂ u)) := by
    refine ⟨h₂.symm θ,?_⟩
    rw [h₂.apply_symm_apply]
    exact sub_pos.mpr (h₁.symm.strictMono hθ)
  have hh := periodic_integral_pos hT hc hp hn hpos
  rw [conjugacy_difference_integral h₁ h₂ hdeck₁ hdeck₂ hc₁ hc₂] at hh
  nlinarith

theorem ordered_same_frequency_eq (h₁ h₂ : ℝ ≃o ℝ) {T ω : ℝ}
    {F₁ F₂ : ℝ → ℝ} (hT : 0<T)
    (hdeck₁ : ∀ u, h₁ (u+T)=h₁ u+T) (hdeck₂ : ∀ u, h₂ (u+T)=h₂ u+T)
    (hc₁ : ∀ u, F₁ (h₁ u)=h₁ (u+ω)) (hc₂ : ∀ u, F₂ (h₂ u)=h₂ (u+ω))
    (hF : ∀ θ, F₁ θ≤F₂ θ) : F₁=F₂ := by
  funext θ
  by_contra he
  have hlt : F₁ θ<F₂ θ := by
    rcases (hF θ).eq_or_lt with hh | hh
    · exact (he hh).elim
    · exact hh
  exact (lt_irrefl ω) (strict_ordered_frequency_lt h₁ h₂ hT hdeck₁ hdeck₂ hc₁ hc₂ hF ⟨θ,hlt⟩)

theorem ordered_twist_graph_unique (h₁ h₂ : ℝ ≃o ℝ) {T ω : ℝ}
    {M : ℝ → ℝ → ℝ} {ρ₁ ρ₂ : ℝ → ℝ} {S : ℝ → Set ℝ} (hT : 0<T)
    (hdeck₁ : ∀ u, h₁ (u+T)=h₁ u+T) (hdeck₂ : ∀ u, h₂ (u+T)=h₂ u+T)
    (hc₁ : ∀ u, M (h₁ u) (ρ₁ (h₁ u))=h₁ (u+ω))
    (hc₂ : ∀ u, M (h₂ u) (ρ₂ (h₂ u))=h₂ (u+ω))
    (horder : ∀ θ, ρ₁ θ≤ρ₂ θ) (hρ₁ : ∀ θ, ρ₁ θ∈S θ) (hρ₂ : ∀ θ, ρ₂ θ∈S θ)
    (htwist : ∀ θ, StrictMonoOn (M θ) (S θ)) : ρ₁=ρ₂ := by
  have he := ordered_same_frequency_eq h₁ h₂ hT hdeck₁ hdeck₂ hc₁ hc₂
    (fun θ => (htwist θ).monotoneOn (hρ₁ θ) (hρ₂ θ) (horder θ))
  funext θ
  exact (htwist θ).injOn (hρ₁ θ) (hρ₂ θ) (congrFun he θ)

theorem ordered_antitwist_graph_unique (h₁ h₂ : ℝ ≃o ℝ) {T ω : ℝ}
    {M : ℝ → ℝ → ℝ} {ρ₁ ρ₂ : ℝ → ℝ} {S : ℝ → Set ℝ} (hT : 0<T)
    (hdeck₁ : ∀ u, h₁ (u+T)=h₁ u+T) (hdeck₂ : ∀ u, h₂ (u+T)=h₂ u+T)
    (hc₁ : ∀ u, M (h₁ u) (ρ₁ (h₁ u))=h₁ (u+ω))
    (hc₂ : ∀ u, M (h₂ u) (ρ₂ (h₂ u))=h₂ (u+ω))
    (horder : ∀ θ, ρ₁ θ≤ρ₂ θ) (hρ₁ : ∀ θ, ρ₁ θ∈S θ) (hρ₂ : ∀ θ, ρ₂ θ∈S θ)
    (htwist : ∀ θ, StrictAntiOn (M θ) (S θ)) : ρ₁=ρ₂ := by
  have he := ordered_same_frequency_eq h₂ h₁ hT hdeck₂ hdeck₁ hc₂ hc₁
    (fun θ => (htwist θ).antitoneOn (hρ₁ θ) (hρ₂ θ) (horder θ))
  funext θ
  exact (htwist θ).injOn (hρ₁ θ) (hρ₂ θ) (congrFun he θ).symm

end ABCFlow.RotationAverage

