/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.JointAnalyticFlow
import ABCFlow.AnalyticImplicit
import ABCFlow.EventDerivative
import ABCFlow.CrossingWindow

/-! Analytic transverse events of the actual flow, including tilted sections.

The ambient event is locally unique. This identifies it with the existing
certified hit-time function on its domain, even at boundary points of a
closed source domain. No openness of a certificate domain is assumed.
-/

set_option autoImplicit false

namespace ABCFlow

open Filter Set
open scoped Topology

private theorem scalar_map_invertible {c : ℝ} (hc : c ≠ 0) :
    (ContinuousLinearMap.toSpanSingleton ℝ c).IsInvertible := by
  apply ContinuousLinearMap.IsInvertible.of_inverse
    (g := ContinuousLinearMap.toSpanSingleton ℝ c⁻¹)
  · ext
    simp [hc]
  · ext
    simp [hc]

/-- A transverse crossing of any affine plane has analytic time and point germs.
The final equivalence is the local uniqueness needed to identify a chosen
certified crossing with this analytic germ. -/
theorem exists_analytic_event (ℓ : Space →L[ℝ] ℝ) (x : Space) (t : ℝ)
    (ht : ℓ (field (coverFlow t x)) ≠ 0) :
    ∃ τ : Space → ℝ,
      τ x = t ∧ AnalyticAt ℝ τ x ∧
      AnalyticAt ℝ (fun y => coverFlow (τ y) y) x ∧
      (∀ᶠ y in 𝓝 x, ℓ (coverFlow (τ y) y) = ℓ (coverFlow t x)) ∧
      (∀ᶠ p : Space × ℝ in 𝓝 (x, t),
        ℓ (coverFlow p.2 p.1) = ℓ (coverFlow t x) ↔ τ p.1 = p.2) := by
  let f : Space × ℝ → ℝ := fun p => ℓ (coverFlow p.2 p.1)
  let d₁ : Space →L[ℝ] ℝ := ℓ.comp (fderiv ℝ (coverFlow t) x)
  let d₂ : ℝ →L[ℝ] ℝ := ContinuousLinearMap.toSpanSingleton ℝ (ℓ (field (coverFlow t x)))
  have hswap : HasStrictFDerivAt (fun p : Space × ℝ => (p.2, p.1))
      ((ContinuousLinearMap.snd ℝ Space ℝ).prod (ContinuousLinearMap.fst ℝ Space ℝ))
      (x, t) := hasStrictFDerivAt_snd.prodMk hasStrictFDerivAt_fst
  have hflow := (coverFlow_hasStrictFDerivAt_joint (t, x)).comp (x, t) hswap
  have hd : HasStrictFDerivAt f (d₁.coprod d₂) (x, t) := by
    have h := ℓ.hasStrictFDerivAt.comp (x, t) hflow
    convert! h using 1
    ext p <;> simp [d₁, d₂, ContinuousLinearMap.coprod_apply, map_add, map_smul, add_comm]
  have hf : AnalyticAt ℝ f (x, t) := by
    have hs : AnalyticAt ℝ (fun p : Space × ℝ => (p.2, p.1)) (x, t) :=
      analyticAt_snd.prod analyticAt_fst
    have ha := (coverFlow_analyticAt_joint t x).comp
      (f := fun p : Space × ℝ => (p.2, p.1)) (x := (x, t)) hs
    exact (ℓ.analyticAt (coverFlow t x)).comp
      (f := fun p : Space × ℝ => coverFlow p.2 p.1) (x := (x, t)) ha
  have hi : ((d₁.coprod d₂) ∘L ContinuousLinearMap.inr ℝ Space ℝ).IsInvertible := by
    have he : (d₁.coprod d₂) ∘L ContinuousLinearMap.inr ℝ Space ℝ = d₂ := by
      ext s
      simp
    rw [he]
    exact scalar_map_invertible ht
  let τ := hd.implicitFunctionOfProdDomain hi
  have he := hd.eventually_apply_eq_iff_implicitFunctionOfProdDomain hi
  have h0 : τ x = t := he.self_of_nhds.mp rfl
  have ha : AnalyticAt ℝ τ x := hd.analyticAt_implicitFunctionOfProdDomain hf hi
  refine ⟨τ, h0, ha, ?_, hd.eventually_apply_implicitFunctionOfProdDomain hi, he⟩
  exact (coverFlow_analyticAt_joint (τ x) x).comp
    (f := fun y : Space => (τ y, y)) (ha.prod analyticAt_id)

namespace LocalSection

theorem hitTime_has_analytic_extension (P : LocalSection) (x : P.domain) :
    ∃ τ : Space → ℝ,
      τ x = P.hitTime x ∧ AnalyticAt ℝ τ x ∧
      (∀ᶠ y : P.domain in 𝓝 x, τ y = P.hitTime y) ∧
      AnalyticAt ℝ (fun y => coverFlow (τ y) y) x := by
  have hs : field (coverFlow (P.hitTime x) x) 2 ≠ 0 :=
    ne_of_gt (P.speed_pos.trans_le (P.hitPoint_speed x))
  obtain ⟨τ, h0, ha, hp, _, he⟩ := exists_analytic_event
    (ContinuousLinearMap.proj 2) x (P.hitTime x) hs
  refine ⟨τ, h0, ha, ?_, hp⟩
  have hc : Continuous (fun y : P.domain => ((y : Space), P.hitTime y)) :=
    continuous_subtype_val.prodMk P.hitTime_continuous
  filter_upwards [hc.continuousAt.eventually he] with y hy
  exact hy.mp ((P.hitTime_eq_level y).trans (P.hitTime_eq_level x).symm)

end LocalSection

namespace CrossingWindow

theorem hitTime_has_analytic_extension (W : CrossingWindow) (x : W.domain) :
    ∃ τ : Space → ℝ,
      τ x = W.hitTime x ∧ AnalyticAt ℝ τ x ∧
      (∀ᶠ y : W.domain in 𝓝 x, τ y = W.hitTime y) ∧
      AnalyticAt ℝ (fun y => coverFlow (τ y) y) x := by
  have hs : field (coverFlow (W.hitTime x) x) 2 ≠ 0 :=
    ne_of_gt (W.speed_pos.trans_le (W.hitPoint_speed x))
  obtain ⟨τ, h0, ha, hp, _, he⟩ := exists_analytic_event
    (ContinuousLinearMap.proj 2) x (W.hitTime x) hs
  refine ⟨τ, h0, ha, ?_, hp⟩
  have hc : Continuous (fun y : W.domain => ((y : Space), W.hitTime y)) :=
    continuous_subtype_val.prodMk W.hitTime_continuous
  filter_upwards [hc.continuousAt.eventually he] with y hy
  exact hy.mp ((W.hitTime_eq_level y).trans (W.hitTime_eq_level x).symm)

end CrossingWindow

end ABCFlow

