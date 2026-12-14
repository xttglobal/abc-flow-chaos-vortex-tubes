/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.CoveringMap
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Tactic

/-! Global differentiable arguments of nonvanishing real-parameter curves.
The argument is constructed by lifting the exponential covering. Its
derivative is proved locally using the principal logarithm near one, so no
global choice of principal argument or assumed polar representation is used. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.GlobalPlanarArgument

theorem log_lift_hasDerivAt {g L : ℝ → ℂ} {g' : ℂ} {t : ℝ}
    (hL : ContinuousAt L t) (hexp : ∀ s, Complex.exp (L s) = g s)
    (hg : HasDerivAt g g' t) : HasDerivAt L (g' / g t) t := by
  have hn : g t ≠ 0 := by rw [← hexp]; exact Complex.exp_ne_zero _
  have he : ∀ᶠ s in 𝓝 t,
      -(Real.pi) < (L s - L t).im ∧ (L s - L t).im < Real.pi := by
    have hc : ContinuousAt (fun s => (L s - L t).im) t :=
      Complex.continuous_im.continuousAt.comp (hL.sub continuousAt_const)
    have hm : Ioo (-Real.pi) Real.pi ∈ 𝓝 ((L t - L t).im) := by
      simpa using Ioo_mem_nhds (neg_lt_zero.mpr Real.pi_pos) Real.pi_pos
    exact hc hm
  have hlocal : L =ᶠ[𝓝 t] (fun s => L t + Complex.log (g s / g t)) := by
    filter_upwards [he] with s hs
    have hh := Complex.log_exp hs.1 hs.2.le
    rw [Complex.exp_sub,hexp s,hexp t] at hh
    rw [hh]
    abel
  have hd := (hg.div_const (g t)).clog_real
    (by simpa [div_self hn] using Complex.one_mem_slitPlane)
  have hd' : HasDerivAt (fun s => L t + Complex.log (g s / g t)) (g' / g t) t := by
    simpa [div_self hn] using hd.const_add (L t)
  exact hd'.congr_of_eventuallyEq hlocal

/-- A global differentiable logarithm, with an arbitrarily prescribed lift at
one point. The derivative premise is on the given curve, not on the lift. -/
theorem exists_log_lift {g g' : ℝ → ℂ}
    (hg : ∀ t, HasDerivAt g (g' t) t) (hn : ∀ t, g t ≠ 0)
    (t₀ : ℝ) (z₀ : ℂ) (hz₀ : Complex.exp z₀ = g t₀) :
    ∃ L : ℝ → ℂ, Continuous L ∧ L t₀ = z₀ ∧
      (∀ t, Complex.exp (L t) = g t) ∧
      ∀ t, HasDerivAt L (g' t / g t) t := by
  have hc : Continuous g := continuous_iff_continuousAt.mpr
    fun t => (hg t).continuousAt
  obtain ⟨L,⟨hL₀,hLexp⟩,_⟩ :=
    Complex.isCoveringMapOn_exp.existsUnique_continuousMap_lifts
      (⟨g,hc⟩ : C(ℝ,ℂ)) hz₀ (fun t => hn t)
  have hE (t : ℝ) : Complex.exp (L t) = g t := congrFun hLexp t
  exact ⟨L,L.continuous,hL₀,hE,
    fun t => log_lift_hasDerivAt L.continuous.continuousAt hE (hg t)⟩

/-- A nonvanishing differentiable planar curve has a global real argument.
The positive radial factor and both coordinate identities are retained. -/
theorem exists_argument {u v u' v' : ℝ → ℝ}
    (hu : ∀ t, HasDerivAt u (u' t) t) (hv : ∀ t, HasDerivAt v (v' t) t)
    (hn : ∀ t, u t ≠ 0 ∨ v t ≠ 0) (t₀ : ℝ) :
    ∃ ψ ρ : ℝ → ℝ,
      ψ t₀ = Complex.arg ((u t₀ : ℂ) + (v t₀ : ℂ) * Complex.I) ∧
      Continuous ψ ∧ Continuous ρ ∧ (∀ t, 0 < ρ t) ∧
      (∀ t, u t = ρ t * Real.cos (ψ t) ∧ v t = ρ t * Real.sin (ψ t)) ∧
      ∀ t, HasDerivAt ψ ((u t * v' t - v t * u' t) / (u t ^ 2 + v t ^ 2)) t := by
  let g : ℝ → ℂ := fun t => (u t : ℂ) + (v t : ℂ) * Complex.I
  let dg : ℝ → ℂ := fun t => (u' t : ℂ) + (v' t : ℂ) * Complex.I
  have hd (t : ℝ) : HasDerivAt g (dg t) t :=
    (hu t).ofReal_comp.add ((hv t).ofReal_comp.mul_const Complex.I)
  have hne (t : ℝ) : g t ≠ 0 := by
    intro hz
    have ha := congrArg Complex.re hz
    have hb := congrArg Complex.im hz
    simp [g] at ha hb
    exact (hn t).elim (fun h => h ha) (fun h => h hb)
  obtain ⟨L,hLc,hL₀,hE,hLd⟩ := exists_log_lift hd hne t₀ (Complex.log (g t₀))
    (Complex.exp_log (hne t₀))
  refine ⟨fun t => (L t).im,fun t => Real.exp (L t).re,?_,
    Complex.continuous_im.comp hLc,Real.continuous_exp.comp (Complex.continuous_re.comp hLc),
    fun t => Real.exp_pos _,?_,?_⟩
  · simp [hL₀,Complex.log_im,g]
  · intro t
    have hr := congrArg Complex.re (hE t)
    have hi := congrArg Complex.im (hE t)
    simp only [Complex.exp_re,Complex.exp_im] at hr hi
    constructor
    · simpa [g] using hr.symm
    · simpa [g] using hi.symm
  · intro t
    have h : HasDerivAt (fun r => (L r).im) ((dg t / g t).im) t :=
      Complex.imCLM.hasFDerivAt.comp_hasDerivAt t (hLd t)
    have heq : (dg t / g t).im =
        (u t * v' t - v t * u' t) / (u t ^ 2 + v t ^ 2) := by
      simp [dg,g,Complex.div_im,Complex.normSq_apply,pow_two,sub_div,mul_comm]
    simpa only [heq] using h

end ABCFlow.GlobalPlanarArgument
