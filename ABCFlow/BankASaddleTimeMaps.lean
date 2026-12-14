/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAExact
import ABCFlow.VariationalODE
import ABCFlow.JointAnalyticFlow
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-! Exact split-hyperbolic coordinates for the actual ABC time maps at the
representative Bank A endpoints. Alpha uses forward time one, and beta uses
backward time one, so the two-dimensional manifold is stable in both charts.
The multipliers are derived from the actual variational ODE. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.BankASaddleTimeMaps
open BankA

abbrev Plane := Fin 2 → ℝ

theorem flow_fixed {x : Space} (hx : field x = 0) (t : ℝ) : coverFlow t x = x := by
  have h := coverFlow_unique x (f := fun _ => x)
    (fun t => by simpa only [hx] using hasDerivAt_const t x) rfl
  exact (congrFun h t).symm

theorem derivative_eigen {x v : Space} {μ : ℝ} (hx : field x = 0)
    (hv : jacobian x v = μ • v) (t : ℝ) :
    flowDerivative t x v = Real.exp (μ * t) • v := by
  have h : (fun s => flowDerivative s x v) = (fun s => Real.exp (μ * s) • v) := by
    apply ODE_solution_unique_univ (v := fun _ => jacobian x)
      (s := fun _ => Set.univ) (t₀ := 0)
      (fun _ => (jacobian x).lipschitz.lipschitzOnWith)
    · intro s
      exact ⟨by simpa only [flow_fixed hx s] using flowDerivative_apply_hasDerivAt x v s,
        Set.mem_univ _⟩
    · intro s
      refine ⟨?_, Set.mem_univ _⟩
      have he := ((Real.hasDerivAt_exp (μ*s)).comp s
        ((hasDerivAt_id s).const_mul μ)).smul_const v
      simpa [Function.comp_def, map_smul, hv, smul_smul, mul_comm] using he
    · simp
  exact congrFun h t

def sign (alpha : Bool) : ℝ := if alpha then -1 else 1
def equilibrium (alpha : Bool) : Space := if alpha then arc (Real.pi/2) else arc 0
def time (alpha : Bool) : ℝ := if alpha then 1 else -1

def basisLinear (alpha : Bool) : (Plane × ℝ) ≃ₗ[ℝ] Space where
  toFun p := ![p.1 0 + p.2, sign alpha * (p.2 - p.1 0 - p.1 1), p.1 1 + p.2]
  invFun v :=
    (![v 0 - (v 0 + sign alpha * v 1 + v 2)/3,
        v 2 - (v 0 + sign alpha * v 1 + v 2)/3],
      (v 0 + sign alpha * v 1 + v 2)/3)
  left_inv p := by
    apply Prod.ext
    · ext i
      fin_cases i <;> cases alpha <;> simp [sign] <;> ring
    · cases alpha <;> simp [sign] <;> ring
  right_inv v := by
    ext i
    fin_cases i <;> cases alpha <;> simp [sign] <;> ring
  map_add' p q := by
    ext i
    fin_cases i <;> simp <;> ring
  map_smul' c p := by
    ext i
    fin_cases i <;> simp <;> ring

def basis (alpha : Bool) : (Plane × ℝ) ≃L[ℝ] Space :=
  (basisLinear alpha).toContinuousLinearEquiv

@[simp] theorem basis_apply (alpha : Bool) (p : Plane × ℝ) :
    basis alpha p =
      ![p.1 0 + p.2, sign alpha * (p.2 - p.1 0 - p.1 1), p.1 1 + p.2] := rfl

def stableRate (alpha : Bool) : ℝ := if alpha then -(Real.sqrt 2/2) else Real.sqrt 2/2
def unstableRate (alpha : Bool) : ℝ := if alpha then Real.sqrt 2 else -Real.sqrt 2

theorem equilibrium_field (alpha : Bool) : field (equilibrium alpha) = 0 := by
  cases alpha
  · exact field_short_start
  · exact field_short_end

theorem plane_eigen (alpha : Bool) (u : Plane) :
    jacobian (equilibrium alpha) (basis alpha (u,0)) =
      stableRate alpha • basis alpha (u,0) := by
  cases alpha
  · apply beta_plane_eigen
    simp [basis_apply, sign] <;> ring
  · apply alpha_plane_eigen
    simp [basis_apply, sign] <;> ring

theorem normal_eigen (alpha : Bool) (w : ℝ) :
    jacobian (equilibrium alpha) (basis alpha (0,w)) =
      unstableRate alpha • basis alpha (0,w) := by
  cases alpha
  · rw [show basis false (0,w) = w • betaNormal by ext i; fin_cases i <;> simp [sign,betaNormal]]
    simpa [unstableRate, equilibrium, smul_smul, mul_comm] using
      congrArg (fun v : Space => w • v) beta_normal_eigen
  · rw [show basis true (0,w) = w • alphaNormal by ext i; fin_cases i <;> simp [sign,alphaNormal]]
    simpa [unstableRate, equilibrium, smul_smul, mul_comm] using
      congrArg (fun v : Space => w • v) alpha_normal_eigen

def stableMultiplier : ℝ := Real.exp (-(Real.sqrt 2/2))
def unstableMultiplier : ℝ := Real.exp (Real.sqrt 2)

def diagonal : (Plane × ℝ) →L[ℝ] (Plane × ℝ) :=
  (stableMultiplier • ContinuousLinearMap.fst ℝ Plane ℝ).prod
    (unstableMultiplier • ContinuousLinearMap.snd ℝ Plane ℝ)

theorem derivative_basis (alpha : Bool) (p : Plane × ℝ) :
    flowDerivative (time alpha) (equilibrium alpha) (basis alpha p) =
      basis alpha (diagonal p) := by
  have hp : p = (p.1,0) + (0,p.2) := by simp
  have hs := derivative_eigen (equilibrium_field alpha) (plane_eigen alpha p.1) (time alpha)
  have hu := derivative_eigen (equilibrium_field alpha) (normal_eigen alpha p.2) (time alpha)
  have hsrate : stableRate alpha * time alpha = -(Real.sqrt 2/2) := by
    cases alpha <;> simp [stableRate,time]
  have hurate : unstableRate alpha * time alpha = Real.sqrt 2 := by
    cases alpha <;> simp [unstableRate,time]
  rw [hsrate] at hs
  rw [hurate] at hu
  calc
    flowDerivative (time alpha) (equilibrium alpha) (basis alpha p) =
        flowDerivative (time alpha) (equilibrium alpha) (basis alpha (p.1,0)) +
        flowDerivative (time alpha) (equilibrium alpha) (basis alpha (0,p.2)) := by
      conv_lhs => rw [hp, map_add, map_add]
    _ = stableMultiplier • basis alpha (p.1,0) +
        unstableMultiplier • basis alpha (0,p.2) := by rw [hs,hu]; rfl
    _ = basis alpha (diagonal p) := by
      rw [← map_smul, ← map_smul, ← map_add]
      congr 1
      apply Prod.ext <;> simp [diagonal]

def saddleMap (alpha : Bool) (p : Plane × ℝ) : Plane × ℝ :=
  (basis alpha).symm (coverFlow (time alpha) (equilibrium alpha + basis alpha p) - equilibrium alpha)

theorem saddleMap_zero (alpha : Bool) : saddleMap alpha 0 = 0 := by
  simp only [saddleMap, map_zero, add_zero,
    flow_fixed (equilibrium_field alpha), sub_self]

theorem saddleMap_analytic (alpha : Bool) (p : Plane × ℝ) :
    AnalyticAt ℝ (saddleMap alpha) p := by
  have hi : AnalyticAt ℝ (fun p => equilibrium alpha + basis alpha p) p :=
    analyticAt_const.add ((basis alpha).toContinuousLinearMap.analyticAt p)
  exact ((basis alpha).symm.toContinuousLinearMap.analyticAt _).comp
    (((coverFlow_analyticAt_spatial (time alpha) _).comp hi).sub analyticAt_const)

theorem saddleMap_hasFDerivAt (alpha : Bool) : HasFDerivAt (saddleMap alpha) diagonal 0 := by
  have he : (basis alpha).symm.toContinuousLinearMap.comp
      ((flowDerivative (time alpha) (equilibrium alpha)).comp
        (basis alpha).toContinuousLinearMap) = diagonal := by
    apply ContinuousLinearMap.ext
    intro p
    change (basis alpha).symm
      (flowDerivative (time alpha) (equilibrium alpha) (basis alpha p)) = diagonal p
    rw [derivative_basis, ContinuousLinearEquiv.symm_apply_apply]
  have hin : HasFDerivAt (fun p => equilibrium alpha + basis alpha p)
      (basis alpha).toContinuousLinearMap (0 : Plane × ℝ) :=
    (basis alpha).toContinuousLinearMap.hasFDerivAt.const_add _
  have hf : HasFDerivAt (coverFlow (time alpha))
      (flowDerivative (time alpha) (equilibrium alpha))
      (equilibrium alpha + basis alpha (0 : Plane × ℝ)) := by
    simpa only [map_zero, add_zero, flowDerivative] using
      (coverFlow_differentiable (time alpha) (equilibrium alpha)).hasFDerivAt
  have hc := hf.comp (0 : Plane × ℝ) hin
  have hout := (basis alpha).symm.toContinuousLinearMap.hasFDerivAt.comp (0 : Plane × ℝ)
    (hc.sub_const (equilibrium alpha))
  change HasFDerivAt (saddleMap alpha)
    ((basis alpha).symm.toContinuousLinearMap.comp
      ((flowDerivative (time alpha) (equilibrium alpha)).comp
        (basis alpha).toContinuousLinearMap)) 0 at hout
  rwa [he] at hout

theorem multiplier_gaps : |stableMultiplier| < 1 ∧ 1 < |unstableMultiplier| := by
  have hs : 0 < Real.sqrt (2 : ℝ) := Real.sqrt_pos.mpr (by norm_num)
  constructor
  · rw [stableMultiplier, abs_of_pos (Real.exp_pos _), Real.exp_lt_one_iff]
    linarith
  · rw [unstableMultiplier, abs_of_pos (Real.exp_pos _), Real.one_lt_exp_iff]
    exact hs

end ABCFlow.BankASaddleTimeMaps
