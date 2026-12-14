/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnNeighborhood
import ABCFlow.KAMHigherDerivativeScaling
import ABCFlow.ScaledFlowJointJet

/-! Exact section coordinates and all-order affine/shifted-graph derivatives.
Local regularity of the supplied time and return map is sufficient. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
open Filter
open scoped Topology ContDiff

def sectionLinear (c : Core) : Plane →L[ℝ] Space :=
  Foundations.Dynamics.chartLinear (e₁ c) (e₂ c)

def sectionCoordinates : Core → Space →L[ℝ] Plane
  | .i => ContinuousLinearMap.pi ![ContinuousLinearMap.proj 1, ContinuousLinearMap.proj 2]
  | .ii => ContinuousLinearMap.pi ![-ContinuousLinearMap.proj 1, ContinuousLinearMap.proj 2]

theorem chart_eq_base_add_sectionLinear (c : Core) (v : Plane) :
    chart c v = base c + sectionLinear c v := by
  simp only [chart, Foundations.Dynamics.chart, sectionLinear, Foundations.Dynamics.chartLinear]
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smulRight_apply,
    ContinuousLinearMap.proj_apply]
  abel

theorem sectionCoordinates_apply (c : Core) (x : Space) :
    sectionCoordinates c x = coordinates c x := by
  cases c <;> ext j <;> fin_cases j <;> simp [sectionCoordinates, coordinates]

@[simp] theorem sectionCoordinates_sectionLinear (c : Core) (v : Plane) :
    sectionCoordinates c (sectionLinear c v) = v := by
  cases c <;> ext j <;> fin_cases j <;>
    simp [sectionCoordinates, sectionLinear, Foundations.Dynamics.chartLinear, e₁, e₂]

@[simp] theorem normal_sectionLinear (c : Core) (v : Plane) :
    normal c (sectionLinear c v) = 0 := by
  cases c <;> simp [normal, sectionLinear, Foundations.Dynamics.chartLinear, e₁, e₂] <;> ring

def fixedTimeSource (c : Core) (T : ℝ) (v : Plane) : Space := scaledFlow T (chart c v)
def shiftedEventGraph (c : Core) (T : ℝ) (τ : Plane → ℝ) (v : Plane) : ℝ × Space :=
  (τ v - T, fixedTimeSource c T v)

theorem fixedTimeSource_contDiff (c : Core) (T : ℝ) (n : ℕ∞) :
    ContDiff ℝ n (fixedTimeSource c T) := by
  have hc : ContDiff ℝ n (chart c) := by
    rw [contDiff_iff_contDiffAt]
    exact fun v => (chart_analyticAt c v).contDiffAt
  exact (scaledFlow_contDiff_spatial T n).comp hc

theorem fixedTimeSource_iterated (c : Core) (T : ℝ) (n : ℕ) (m : Plane) (d : Fin n → Plane) :
    iteratedFDeriv ℝ n (fixedTimeSource c T) m d =
      iteratedFDeriv ℝ n (scaledFlow T) (chart c m) (fun j => sectionLinear c (d j)) := by
  let f : Space → Space := fun z => scaledFlow T (base c + z)
  have hf : ContDiff ℝ n f := (scaledFlow_contDiff_spatial T n).comp
    (contDiff_const.add contDiff_id)
  have he : fixedTimeSource c T = f ∘ sectionLinear c := by
    funext v
    simp only [fixedTimeSource, Function.comp_apply, f, chart_eq_base_add_sectionLinear]
  rw [he, (sectionLinear c).iteratedFDeriv_comp_right hf m le_rfl]
  change iteratedFDeriv ℝ n (fun z => scaledFlow T (base c + z)) (sectionLinear c m)
    (fun j => sectionLinear c (d j)) = _
  rw [iteratedFDeriv_comp_add_left, ← chart_eq_base_add_sectionLinear]

theorem shiftedEventGraph_contDiffAt (c : Core) (T : ℝ) (τ : Plane → ℝ)
    (m : Plane) (n : ℕ∞) (hτ : ContDiffAt ℝ n τ m) :
    ContDiffAt ℝ n (shiftedEventGraph c T τ) m :=
  (hτ.sub contDiffAt_const).prodMk (fixedTimeSource_contDiff c T n).contDiffAt

theorem shiftedEventGraph_at (c : Core) (T : ℝ) (τ : Plane → ℝ) (m : Plane) (hτ : τ m = T) :
    shiftedEventGraph c T τ m = (0, fixedTimeSource c T m) := by
  simp only [shiftedEventGraph, hτ, sub_self]

theorem shiftedEventGraph_flow (c : Core) (T : ℝ) (τ : Plane → ℝ) (v : Plane) :
    scaledFlow (shiftedEventGraph c T τ v).1 (shiftedEventGraph c T τ v).2 =
      scaledFlow (τ v) (chart c v) := by
  change scaledFlow (τ v - T) (scaledFlow T (chart c v)) = _
  rw [← scaledFlow_add, sub_add_cancel]

theorem shiftedEventGraph_iterated (c : Core) (T : ℝ) (τ : Plane → ℝ)
    (m : Plane) (n : ℕ) (hn : n ≠ 0) (hτ : ContDiffAt ℝ n τ m) (d : Fin n → Plane) :
    iteratedFDeriv ℝ n (shiftedEventGraph c T τ) m d =
      (iteratedFDeriv ℝ n τ m d, iteratedFDeriv ℝ n (fixedTimeSource c T) m d) := by
  unfold shiftedEventGraph
  rw [iteratedFDeriv_prodMk (hτ.sub contDiffAt_const)
    (fixedTimeSource_contDiff c T n).contDiffAt le_rfl]
  change (iteratedFDeriv ℝ n (fun v => τ v - T) m d,
    iteratedFDeriv ℝ n (fixedTimeSource c T) m d) = _
  rw [fun_iteratedFDeriv_sub_apply hτ contDiffAt_const, iteratedFDeriv_const_of_ne hn,
    Pi.zero_apply, sub_zero]

theorem returnEndpoint_iterated (c : Core) (P : Plane → Plane) (m : Plane)
    (n : ℕ) (hn : n ≠ 0) (hP : ContDiffAt ℝ n P m) (d : Fin n → Plane) :
    iteratedFDeriv ℝ n (fun v => chart c (P v) + scaledDeck (winding c)) m d =
      sectionLinear c (iteratedFDeriv ℝ n P m d) := by
  have he : (fun v => chart c (P v) + scaledDeck (winding c)) =
      (sectionLinear c ∘ P) + (fun _ => base c + scaledDeck (winding c)) := by
    funext v
    simp only [Pi.add_apply, Function.comp_apply, chart_eq_base_add_sectionLinear]
    abel
  rw [he, iteratedFDeriv_add_apply ((sectionLinear c).contDiff.contDiffAt.comp m hP) contDiffAt_const,
    iteratedFDeriv_const_of_ne hn, Pi.zero_apply, add_zero,
    (sectionLinear c).iteratedFDeriv_comp_left hP le_rfl]
  rfl

theorem returnEquation_shifted (c : Core) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane)
    (m : Plane) (he : ReturnEquation c τ P m) :
    (fun v => chart c (P v) + scaledDeck (winding c)) =ᶠ[𝓝 m]
      ((fun q : ℝ × Space => scaledFlow q.1 q.2) ∘ shiftedEventGraph c T τ) := by
  filter_upwards [he] with v hv
  simpa only [Function.comp_apply, shiftedEventGraph_flow] using hv

end ABCFlow.KAM

