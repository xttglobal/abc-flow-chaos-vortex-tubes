/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularPhysicalCircles
import ABCFlow.AnnularChartGeometry

/-! The same invariant lift in complex Cartesian coordinates, with its
literal physical-circle trace and an explicit strip-domain budget. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.Moser.AnalyticInvariantLift
open Cohomological Annular RealPair RealComplexMultilinear
variable {K : ℂ → ℂ} {ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift K ω F V)

def cartesianExtension (ρ : ℝ) (ζ : ℂ) : ℂ × ℂ :=
  polarCartesian ρ (L.curve ζ).1 (L.curve ζ).2

theorem cartesian_extension_analytic (ρ : ℝ) :
    AnalyticOnNhd ℂ (L.cartesianExtension ρ) (strip L.width) := by
  intro ζ hζ
  exact (polarCartesian_analyticAt ρ (L.curve ζ)).fun_comp (L.analytic ζ hζ)

theorem cartesian_extension_periodic (ρ : ℝ) (ζ : ℂ) (hζ : ζ ∈ strip L.width) :
    L.cartesianExtension ρ (ζ+((2*Real.pi : ℝ) : ℂ))=L.cartesianExtension ρ ζ := by
  have hd := L.deck 1 ζ hζ
  simp only [Int.cast_one, one_mul] at hd
  unfold cartesianExtension
  rw [hd]
  change polarCartesian ρ ((L.curve ζ).1+((2*Real.pi : ℝ) : ℂ)) (L.curve ζ).2 = _
  simpa only [Int.cast_one, one_mul, Complex.ofReal_mul, Complex.ofReal_ofNat] using
    polarCartesian_deck ρ (L.curve ζ).1 (L.curve ζ).2 1

theorem cartesian_extension_trace (ρ u : ℝ) :
    L.cartesianExtension ρ (u : ℂ)=realSlice (L.physicalCircle ρ (Circle.exp u)) := by
  have hr := eq_realPart (L.real u)
  have h₁ : (L.curve (u : ℂ)).1=((L.curve (u : ℂ)).1.re : ℂ) := congrArg Prod.fst hr
  have h₂ : (L.curve (u : ℂ)).2=((L.curve (u : ℂ)).2.re : ℂ) := congrArg Prod.snd hr
  have ht : (ρ : ℂ)*((L.curve (u : ℂ)).2.re : ℂ)*
      polarPlus ((L.curve (u : ℂ)).1.re : ℂ)=L.physicalCircle ρ (Circle.exp u) := by
    rw [← L.physical_extension_trace]
    simp only [physicalExtension, planarExtension, polarPlus, ← h₁, ← h₂]
    ring
  unfold cartesianExtension
  rw [h₁,h₂,polarCartesian_real,ht]

theorem displacement_nonneg : 0 ≤ L.displacement :=
  (norm_nonneg _).trans (L.bound (0 : ℂ) (L.real_angle_mem 0))

theorem cartesian_extension_bound {ρ s : ℝ} (hρ : 0 ≤ ρ) (hs : s ≤ L.width)
    (ζ : ℂ) (hζ : ζ ∈ strip s) :
    ‖L.cartesianExtension ρ ζ‖ ≤
      ρ*(L.center+L.displacement)*Real.exp (s+L.displacement) := by
  have hz : ζ ∈ strip L.width := lt_of_lt_of_le hζ hs
  have hd := L.bound ζ hz
  have hc : 0 ≤ L.center := by linarith [L.radial_margin,L.displacement_nonneg]
  have hy : ‖(L.curve ζ).2‖ ≤ L.center+L.displacement := by
    have hdiff := (norm_snd_le (L.curve ζ-(ζ,(L.center : ℂ)))).trans hd
    have hh := norm_add_le ((L.curve ζ).2-(L.center : ℂ)) (L.center : ℂ)
    simp only [sub_add_cancel,Complex.norm_of_nonneg hc] at hh
    change ‖(L.curve ζ).2-(L.center : ℂ)‖ ≤ L.displacement at hdiff
    linarith
  have hθ : |(L.curve ζ).1.im| ≤ s+L.displacement := by
    have hdiff := (Complex.abs_im_le_norm ((L.curve ζ).1-ζ)).trans
      ((norm_fst_le (L.curve ζ-(ζ,(L.center : ℂ)))).trans hd)
    have hh := abs_add_le ((L.curve ζ).1.im-ζ.im) ζ.im
    rw [sub_add_cancel] at hh
    rw [Complex.sub_im] at hdiff
    change |ζ.im| < s at hζ
    linarith
  exact polarCartesian_norm hρ hθ hy

end ABCFlow.Moser.AnalyticInvariantLift

