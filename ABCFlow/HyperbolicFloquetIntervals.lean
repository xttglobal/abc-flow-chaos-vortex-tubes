/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.VolumePreservingSpectrum

/-! Literal Floquet intervals for the actual three-dimensional monodromy.
The only numerical input is its transverse trace (full trace minus one). -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.HyperbolicFloquetIntervals
open VolumePreservingSpectrum Matrix

def traceLower : ℝ := 95330365206 / 10000000000
def traceUpper : ℝ := 95330365364 / 10000000000
def unstableLower : ℝ := 94269574 / 10000000
def unstableUpper : ℝ := 94269582 / 10000000
def stableLower : ℝ := 1060784 / 10000000
def stableUpper : ℝ := 1060792 / 10000000

theorem rational_gates :
    2 < traceLower ∧ 1 < unstableLower ∧ 1 < unstableUpper ∧
    unstableLower + unstableLower⁻¹ ≤ traceLower ∧
    traceUpper ≤ unstableUpper + unstableUpper⁻¹ ∧
    stableLower ≤ unstableUpper⁻¹ ∧ unstableLower⁻¹ ≤ stableUpper := by
  norm_num [traceLower, traceUpper, unstableLower, unstableUpper, stableLower, stableUpper]

/-- The printed expanding and contracting multipliers are eigenvalues of the
complexification of M itself, and exhaust its spectrum together with one. -/
theorem certified_multipliers (M : Mat3) (hd : M.det = 1)
    (v : Fin 3 → ℝ) (hv : v ≠ 0) (hf : M *ᵥ v = v)
    (hl : traceLower ≤ M.trace - 1) (hu : M.trace - 1 ≤ traceUpper) :
    ∃ u s : ℝ,
      u ∈ Set.Icc unstableLower unstableUpper ∧
      s ∈ Set.Icc stableLower stableUpper ∧
      1 < u ∧ 0 < s ∧ s < 1 ∧ s = u⁻¹ ∧
      ∀ z : ℂ, Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z ↔
        z = 1 ∨ z = (u : ℂ) ∨ z = (s : ℂ) := by
  rcases rational_gates with ⟨h2,hL,hU,hgateL,hgateU,hsmallL,hsmallU⟩
  have ht : 3 < M.trace := by linarith
  obtain ⟨u,hu1,hip,hil,hsum,hspec⟩ := multipliers M hd v hv hf ht
  have hlu : unstableLower ≤ u ∧ u ≤ unstableUpper :=
    root_bounds hu1 hL hU (by rw [hsum]; exact hl) (by rw [hsum]; exact hu) hgateL hgateU
  have hupos : 0 < u := by linarith
  have hupperpos : 0 < unstableUpper := by linarith
  have hlowerpos : 0 < unstableLower := by linarith
  have hisL : unstableUpper⁻¹ ≤ u⁻¹ := (inv_le_inv₀ hupperpos hupos).mpr hlu.2
  have hisU : u⁻¹ ≤ unstableLower⁻¹ := (inv_le_inv₀ hupos hlowerpos).mpr hlu.1
  exact ⟨u,u⁻¹,hlu,⟨hsmallL.trans hisL,hisU.trans hsmallU⟩,
    hu1,hip,hil,rfl,hspec⟩

end ABCFlow.HyperbolicFloquetIntervals
