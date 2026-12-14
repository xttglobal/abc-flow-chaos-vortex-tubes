/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.StableGraphCommutants
import Mathlib.Topology.Compactness.Compact

/-! Compact families of commuting maps preserve one common neighborhood in
the same stable graph. The quantifiers are uniform in the family parameter,
allowing differentiation in flow time at a fixed graph point. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.StableGraphCommutants
open AnalyticStableSequences BoundedSequenceDichotomy

variable (E F : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

theorem compact_family_preserves_graph
    {P : Type*} [TopologicalSpace P] {K : Set P} (hK : IsCompact K)
    {f : E × F → E × F} {ψ : E → F}
    (hcapture : ∀ᶠ x in 𝓝 (0 : Paths E F), Solves E F f x → x.2 0 = ψ (x.1 0))
    {r C q : ℝ} (hr : 0 < r) (hC : 0 < C) (hq0 : 0 ≤ q) (hq1 : q < 1)
    (hdecay : ∀ ξ, ‖ξ‖ < r → ∀ n : ℕ, ‖f^[n] (ξ,ψ ξ)‖ ≤ C * q^n * ‖ξ‖)
    {T : P → E × F → E × F} (hT : Continuous (fun z : (E × F) × P => T z.2 z.1))
    (hT0 : ∀ t ∈ K, T t 0 = 0) (hcomm : ∀ t ∈ K, Function.Commute f (T t)) :
    ∀ᶠ ξ in 𝓝 (0 : E), ∀ t ∈ K,
      T t (ξ,ψ ξ) = ((T t (ξ,ψ ξ)).1,ψ ((T t (ξ,ψ ξ)).1)) := by
  obtain ⟨ρ,hρ,hcap⟩ := Metric.mem_nhds_iff.mp hcapture
  have he : ∀ᶠ z in 𝓝 (0 : E × F), ∀ t ∈ K, ‖T t z‖ < ρ/2 := by
    apply hK.eventually_forall_of_forall_eventually
    intro t ht
    have hc := hT.continuousAt (x := ((0 : E × F),t))
    rw [ContinuousAt,hT0 t ht] at hc
    have hm : ∀ᶠ z : (E × F) × P in 𝓝 (0,t), T z.2 z.1 ∈ Metric.ball 0 (ρ/2) :=
      hc (Metric.ball_mem_nhds (0 : E × F) (by linarith : 0 < ρ/2))
    exact hm.mono fun z hz => by simpa using hz
  obtain ⟨δ,hδ,hd⟩ := Metric.mem_nhds_iff.mp he
  filter_upwards [Metric.ball_mem_nhds (0 : E) (lt_min hr (div_pos hδ hC))] with ξ hξ
  have hξnorm : ‖ξ‖ < min r (δ/C) := by simpa using hξ
  intro t ht
  have horbit (n : ℕ) : ‖f^[n] (T t (ξ,ψ ξ))‖ ≤ ρ/2 := by
    rw [((hcomm t ht).iterate_left n) (ξ,ψ ξ)]
    apply le_of_lt
    apply hd ?_ t ht
    have hb := hdecay ξ (hξnorm.trans_le (min_le_left _ _)) n
    have hsmall : C * ‖ξ‖ < δ :=
      (lt_div_iff₀' hC).mp (hξnorm.trans_le (min_le_right _ _))
    have hn : ‖f^[n] (ξ,ψ ξ)‖ < δ := calc
      ‖f^[n] (ξ,ψ ξ)‖ ≤ C * q^n * ‖ξ‖ := hb
      _ ≤ C * 1 * ‖ξ‖ := mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left (pow_le_one₀ hq0 hq1.le) hC.le) (norm_nonneg ξ)
      _ < δ := by simpa only [mul_one] using hsmall
    simpa using hn
  let x := boundedOrbit E F f (T t (ξ,ψ ξ)) (ρ/2) horbit
  have hx : x ∈ Metric.ball (0 : Paths E F) ρ := by
    rw [Metric.mem_ball,dist_zero_right]
    exact (boundedOrbit_norm E F f (T t (ξ,ψ ξ)) (ρ/2) horbit (by linarith)).trans_lt
      (by linarith)
  exact Prod.ext rfl (hcap hx (boundedOrbit_solves E F f (T t (ξ,ψ ξ)) (ρ/2) horbit))

end ABCFlow.StableGraphCommutants
