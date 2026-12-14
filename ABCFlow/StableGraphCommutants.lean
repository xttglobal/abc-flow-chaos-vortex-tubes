/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticStableGraph

/-! A continuous map fixing the equilibrium and commuting with the dynamics
preserves the constructed local stable graph. Applied to each time of a flow,
this proves continuous-time local invariance from the time-one construction. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology BoundedContinuousFunction
namespace ABCFlow.StableGraphCommutants
open AnalyticStableSequences BoundedSequenceDichotomy

variable (E F : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

def boundedOrbit (f : E × F → E × F) (y : E × F) (R : ℝ)
    (hb : ∀ n : ℕ, ‖f^[n] y‖ ≤ R) : Paths E F :=
  (BoundedContinuousFunction.ofNormedAddCommGroupDiscrete
    (fun n => (f^[n] y).1) R (fun n => (le_max_left _ _).trans (hb n)),
   BoundedContinuousFunction.ofNormedAddCommGroupDiscrete
    (fun n => (f^[n] y).2) R (fun n => (le_max_right _ _).trans (hb n)))

theorem boundedOrbit_norm (f : E × F → E × F) (y : E × F) (R : ℝ)
    (hb : ∀ n : ℕ, ‖f^[n] y‖ ≤ R) (hR : 0 ≤ R) :
    ‖boundedOrbit E F f y R hb‖ ≤ R := by
  apply max_le
  · apply (BoundedContinuousFunction.norm_le hR).mpr
    intro n
    exact (le_max_left _ _).trans (hb n)
  · apply (BoundedContinuousFunction.norm_le hR).mpr
    intro n
    exact (le_max_right _ _).trans (hb n)

theorem boundedOrbit_solves (f : E × F → E × F) (y : E × F) (R : ℝ)
    (hb : ∀ n : ℕ, ‖f^[n] y‖ ≤ R) : Solves E F f (boundedOrbit E F f y R hb) := by
  intro n
  change f^[n+1] y = f (f^[n] y)
  exact Function.iterate_succ_apply' f n y

theorem commuting_map_preserves_graph {f : E × F → E × F} {ψ : E → F}
    (hcapture : ∀ᶠ x in 𝓝 (0 : Paths E F), Solves E F f x → x.2 0 = ψ (x.1 0))
    {r C q : ℝ} (hr : 0 < r) (hC : 0 < C) (hq0 : 0 ≤ q) (hq1 : q < 1)
    (hdecay : ∀ ξ, ‖ξ‖ < r → ∀ n : ℕ, ‖f^[n] (ξ,ψ ξ)‖ ≤ C * q^n * ‖ξ‖)
    {T : E × F → E × F} (hT : ContinuousAt T 0) (hT0 : T 0 = 0)
    (hcomm : Function.Commute f T) :
    ∀ᶠ ξ in 𝓝 (0 : E), T (ξ,ψ ξ) = ((T (ξ,ψ ξ)).1,ψ ((T (ξ,ψ ξ)).1)) := by
  obtain ⟨ρ,hρ,hcap⟩ := Metric.mem_nhds_iff.mp hcapture
  have he : ∀ᶠ z in 𝓝 (0 : E × F), ‖T z‖ < ρ/2 := by
    have ht : Tendsto T (𝓝 0) (𝓝 0) := by simpa only [ContinuousAt,hT0] using hT
    have hm : ∀ᶠ z in 𝓝 (0 : E × F), T z ∈ Metric.ball 0 (ρ/2) :=
      ht (Metric.ball_mem_nhds (0 : E × F) (by linarith : 0 < ρ/2))
    exact hm.mono fun z hz => by simpa using hz
  obtain ⟨δ,hδ,hd⟩ := Metric.mem_nhds_iff.mp he
  have hs : 0 < min r (δ/C) := lt_min hr (div_pos hδ hC)
  filter_upwards [Metric.ball_mem_nhds (0 : E) hs] with ξ hξ
  have hξnorm : ‖ξ‖ < min r (δ/C) := by simpa using hξ
  have horbit (n : ℕ) : ‖f^[n] (T (ξ,ψ ξ))‖ ≤ ρ/2 := by
    rw [(hcomm.iterate_left n) (ξ,ψ ξ)]
    apply le_of_lt
    apply hd
    have hb := hdecay ξ (hξnorm.trans_le (min_le_left _ _)) n
    have hsmall : C * ‖ξ‖ < δ :=
      (lt_div_iff₀' hC).mp (hξnorm.trans_le (min_le_right _ _))
    have hn : ‖f^[n] (ξ,ψ ξ)‖ < δ := calc
      ‖f^[n] (ξ,ψ ξ)‖ ≤ C * q^n * ‖ξ‖ := hb
      _ ≤ C * 1 * ‖ξ‖ := mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left (pow_le_one₀ hq0 hq1.le) hC.le) (norm_nonneg ξ)
      _ < δ := by simpa only [mul_one] using hsmall
    simpa using hn
  let x := boundedOrbit E F f (T (ξ,ψ ξ)) (ρ/2) horbit
  have hx : x ∈ Metric.ball (0 : Paths E F) ρ := by
    have hn := boundedOrbit_norm E F f (T (ξ,ψ ξ)) (ρ/2) horbit (by linarith)
    rw [Metric.mem_ball,dist_zero_right]
    exact hn.trans_lt (by linarith)
  have hy := hcap hx (boundedOrbit_solves E F f (T (ξ,ψ ξ)) (ρ/2) horbit)
  exact Prod.ext rfl hy

/-- Every convergent orbit eventually lies on the same constructed graph.
This identifies its flow saturation with the stable basin, rather than merely
constructing a surface whose points happen to converge. -/
theorem convergent_orbit_eventually_in_graph {f : E × F → E × F} {ψ : E → F}
    (hcapture : ∀ᶠ x in 𝓝 (0 : Paths E F), Solves E F f x → x.2 0 = ψ (x.1 0))
    {y : E × F} (hy : Tendsto (fun n : ℕ => f^[n] y) atTop (𝓝 0)) :
    ∀ᶠ n : ℕ in atTop, (f^[n] y).2 = ψ ((f^[n] y).1) := by
  obtain ⟨ρ,hρ,hcap⟩ := Metric.mem_nhds_iff.mp hcapture
  have hsmall : ∀ᶠ n : ℕ in atTop, ‖f^[n] y‖ < ρ/2 := by
    have hm : ∀ᶠ n : ℕ in atTop, f^[n] y ∈ Metric.ball 0 (ρ/2) :=
      hy (Metric.ball_mem_nhds (0 : E × F) (by linarith : 0 < ρ/2))
    exact hm.mono fun n hn => by simpa using hn
  obtain ⟨N,hN⟩ := eventually_atTop.mp hsmall
  filter_upwards [eventually_ge_atTop N] with n hn
  have hb (m : ℕ) : ‖f^[m] (f^[n] y)‖ ≤ ρ/2 := by
    rw [← Function.iterate_add_apply]
    exact (hN (m+n) (by omega)).le
  have hx : boundedOrbit E F f (f^[n] y) (ρ/2) hb ∈ Metric.ball (0 : Paths E F) ρ := by
    rw [Metric.mem_ball,dist_zero_right]
    exact (boundedOrbit_norm E F f (f^[n] y) (ρ/2) hb (by linarith)).trans_lt (by linarith)
  exact hcap hx (boundedOrbit_solves E F f (f^[n] y) (ρ/2) hb)

theorem exists_graph_preserved_by_commuting_maps {f : E × F → E × F} (a b : ℝ)
    (ha : |a| < 1) (hb : 1 < |b|) (hf : AnalyticAt ℝ f 0) (h0 : f 0 = 0)
    (hd : HasFDerivAt f (diagonal E F a b) 0) :
    ∃ ψ : E → F, AnalyticAt ℝ ψ 0 ∧ ψ 0 = 0 ∧
      HasFDerivAt ψ (0 : E →L[ℝ] F) 0 ∧
      ∀ T : E × F → E × F, ContinuousAt T 0 → T 0 = 0 → Function.Commute f T →
        ∀ᶠ ξ in 𝓝 (0 : E), T (ξ,ψ ξ) = ((T (ξ,ψ ξ)).1,ψ ((T (ξ,ψ ξ)).1)) := by
  let q := (|a|+1)/2
  have haq : |a| < q := by dsimp [q]; linarith
  have hq1 : q < 1 := by dsimp [q]; linarith
  obtain ⟨ψ,hψa,hψ0,hψd,hi,⟨r,C,hr,hC,hdec⟩,hcap⟩ :=
    AnalyticStableGraph.exists_analytic_stable_graph E F a b ha hb hf h0 hd haq hq1
  refine ⟨ψ,hψa,hψ0,hψd,fun T hT hT0 hcomm => ?_⟩
  exact commuting_map_preserves_graph E F hcap hr hC ((abs_nonneg a).trans haq.le) hq1
    (fun ξ hξ => (hdec ξ hξ).1) hT hT0 hcomm

end ABCFlow.StableGraphCommutants
