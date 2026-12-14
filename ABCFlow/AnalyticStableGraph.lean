/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticStableSequences
import ABCFlow.LocalStableGraphDecay

/-! Actual analytic stable graphs, with tangency, invariance and geometric
convergence, constructed from an analytic map with split hyperbolic derivative. -/
set_option autoImplicit false
noncomputable section
open Filter
open scoped Topology BoundedContinuousFunction
namespace ABCFlow.AnalyticStableGraph
open BoundedSequenceDichotomy AnalyticStableSequences

variable (E F : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

def unstableHead : Paths E F →L[ℝ] F :=
  (head F).comp (ContinuousLinearMap.snd ℝ (Seq E) (Seq F))

def advance : Paths E F →L[ℝ] Paths E F :=
  ((shiftLeft E).comp (ContinuousLinearMap.fst ℝ (Seq E) (Seq F))).prod
    ((shiftLeft F).comp (ContinuousLinearMap.snd ℝ (Seq E) (Seq F)))

theorem inverse_unstable_zero (a b : ℝ) (ha : |a| < 1) (hb : 1 < |b|) (ξ : E) :
    ((dichotomy E F a b ha hb).symm (parameterData E F ξ)).2 = 0 := by
  apply (unstable F b hb).injective
  have hh := congrArg Prod.snd ((dichotomy E F a b ha hb).apply_symm_apply
    (parameterData E F ξ))
  change unstable F b hb ((dichotomy E F a b ha hb).symm (parameterData E F ξ)).2 = 0 at hh
  simpa only [map_zero] using hh

theorem tangent_operator (a b : ℝ) (ha : |a| < 1) (hb : 1 < |b|) :
    (unstableHead E F).comp ((dichotomy E F a b ha hb).symm.toContinuousLinearMap.comp
      (parameterData E F)) = 0 := by
  apply ContinuousLinearMap.ext
  intro ξ
  change (((dichotomy E F a b ha hb).symm (parameterData E F ξ)).2) 0 = 0
  rw [inverse_unstable_zero]
  rfl

/-- A stable graph with zero unstable derivative and actual local invariance.
Every sufficiently small bounded forward trajectory starts on this graph. -/
theorem exists_analytic_invariant_graph {f : E × F → E × F} (a b : ℝ)
    (ha : |a| < 1) (hb : 1 < |b|) (hf : AnalyticAt ℝ f 0) (h0 : f 0 = 0)
    (hd : HasFDerivAt f (diagonal E F a b) 0) :
    ∃ ψ : E → F, AnalyticAt ℝ ψ 0 ∧ ψ 0 = 0 ∧ HasFDerivAt ψ (0 : E →L[ℝ] F) 0 ∧
      (let g := fun ξ => (f (ξ, ψ ξ)).1
       AnalyticAt ℝ g 0 ∧ g 0 = 0 ∧ HasFDerivAt g (a • ContinuousLinearMap.id ℝ E) 0 ∧
       (∀ᶠ ξ in 𝓝 0, f (ξ, ψ ξ) = (g ξ, ψ (g ξ)))) ∧
      (∀ᶠ x in 𝓝 (0 : Paths E F), Solves E F f x → x.2 0 = ψ (x.1 0)) := by
  obtain ⟨X,hXa,hX0,hXd,hsolve,hunique⟩ :=
    exists_analytic_sequence_chart E F a b ha hb hf h0 hd
  let ψ := fun ξ => unstableHead E F (X ξ)
  have hψa : AnalyticAt ℝ ψ 0 := ((unstableHead E F).analyticAt _).comp hXa
  have hψ0 : ψ 0 = 0 := by simp only [ψ,hX0,map_zero]
  have hψd : HasFDerivAt ψ (0 : E →L[ℝ] F) 0 := by
    have hh := (unstableHead E F).hasFDerivAt.comp 0 hXd
    rw [tangent_operator E F a b ha hb] at hh
    convert! hh using 1
  let G := fun ξ => (ξ, ψ ξ)
  have hG0 : G 0 = 0 := by simp [G,hψ0]
  have hGa : AnalyticAt ℝ G 0 := analyticAt_id.prod hψa
  have hGd : HasFDerivAt G ((ContinuousLinearMap.id ℝ E).prod (0 : E →L[ℝ] F)) 0 :=
    (hasFDerivAt_id (0 : E)).prodMk hψd
  let g := fun ξ => (f (ξ, ψ ξ)).1
  have hga : AnalyticAt ℝ g 0 :=
    ((ContinuousLinearMap.fst ℝ E F).analyticAt _).comp (hf.comp_of_eq hGa hG0)
  have hg0 : g 0 = 0 := by change (f (G 0)).1 = 0; rw [hG0,h0]; rfl
  have hgd : HasFDerivAt g (a • ContinuousLinearMap.id ℝ E) 0 := by
    have hd' : HasFDerivAt f (diagonal E F a b) (G 0) := by rw [hG0]; exact hd
    convert! (ContinuousLinearMap.fst ℝ E F).hasFDerivAt.comp 0 (hd'.comp 0 hGd) using 1
  have hXcont : Tendsto X (𝓝 0) (𝓝 0) :=
    by simpa only [ContinuousAt,hX0] using hXa.continuousAt
  have hscont : Tendsto (fun ξ => advance E F (X ξ)) (𝓝 0) (𝓝 0) := by
    have ht : Tendsto (advance E F) (𝓝 0) (𝓝 0) :=
      by simpa only [ContinuousAt,map_zero] using (advance E F).continuous.continuousAt (x := 0)
    exact ht.comp hXcont
  have hi : ∀ᶠ ξ in 𝓝 0, f (ξ, ψ ξ) = (g ξ, ψ (g ξ)) := by
    filter_upwards [hsolve, hscont hunique] with ξ hx hu
    have hxshift : Solves E F f (advance E F (X ξ)) := fun n => hx.2 (n+1)
    have hshift := hu hxshift
    have hfirst : (X ξ).1 1 = g ξ := by
      have hh := congrArg Prod.fst (hx.2 0)
      change (X ξ).1 1 = (f ((X ξ).1 0,ψ ξ)).1 at hh
      simpa only [hx.1] using hh
    have hsecond : (X ξ).2 1 = ψ (g ξ) := by
      have hh := congrArg (fun x : Paths E F => x.2 0) hshift
      change (X ξ).2 1 = ψ ((X ξ).1 1) at hh
      simpa only [hfirst] using hh
    have he := hx.2 0
    change ((X ξ).1 1, (X ξ).2 1) = f ((X ξ).1 0,ψ ξ) at he
    simpa only [hx.1,hfirst,hsecond] using he.symm
  refine ⟨ψ,hψa,hψ0,hψd,⟨hga,hg0,hgd,hi⟩,?_⟩
  filter_upwards [hunique] with x hx hs
  exact congrArg (fun y : Paths E F => y.2 0) (hx hs)

/-- The graph is an actual stable manifold: it is analytic, tangent to the
stable subspace, locally invariant, and its points converge geometrically
under iteration of the original map. -/
theorem exists_analytic_stable_graph {f : E × F → E × F} (a b : ℝ)
    (ha : |a| < 1) (hb : 1 < |b|) (hf : AnalyticAt ℝ f 0) (h0 : f 0 = 0)
    (hd : HasFDerivAt f (diagonal E F a b) 0) {q : ℝ} (haq : |a| < q) (hq : q < 1) :
    ∃ ψ : E → F, AnalyticAt ℝ ψ 0 ∧ ψ 0 = 0 ∧ HasFDerivAt ψ (0 : E →L[ℝ] F) 0 ∧
      (∀ᶠ ξ in 𝓝 0, f (ξ,ψ ξ) = ((f (ξ,ψ ξ)).1,ψ ((f (ξ,ψ ξ)).1))) ∧
      (∃ r C : ℝ, 0 < r ∧ 0 < C ∧ ∀ ξ, ‖ξ‖ < r →
        (∀ n, ‖f^[n] (ξ,ψ ξ)‖ ≤ C * q^n * ‖ξ‖) ∧
        Tendsto (fun n => f^[n] (ξ,ψ ξ)) atTop (𝓝 0)) ∧
      (∀ᶠ x in 𝓝 (0 : Paths E F), Solves E F f x → x.2 0 = ψ (x.1 0)) := by
  obtain ⟨ψ,hψa,hψ0,hψd,hg,hu⟩ := exists_analytic_invariant_graph E F a b ha hb hf h0 hd
  have hnorm : ‖a • ContinuousLinearMap.id ℝ E‖ < q := by
    calc
      ‖a • ContinuousLinearMap.id ℝ E‖ ≤ |a| * 1 := by
        rw [norm_smul,Real.norm_eq_abs]
        exact mul_le_mul_of_nonneg_left ContinuousLinearMap.norm_id_le (abs_nonneg a)
      _ < q := by simpa using haq
  obtain ⟨r,C,hr,hC,hdec⟩ := LocalStableGraphDecay.graph_geometric_decay
    hg.2.2.1 hg.2.1 hψd hψ0 hg.2.2.2 hnorm hq
  exact ⟨ψ,hψa,hψ0,hψd,hg.2.2.2,⟨r,C,hr,hC,fun ξ hξ =>
    ⟨fun n => (hdec ξ hξ).1 n |>.2,(hdec ξ hξ).2⟩⟩,hu⟩

end ABCFlow.AnalyticStableGraph
