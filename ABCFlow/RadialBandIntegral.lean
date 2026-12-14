/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialBandGeometry
import ABCFlow.RadialWeightedIntegral

/-! Planar radial-band volume via the actual polar Jacobian and symmetric Tonelli. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry
open Set MeasureTheory
open scoped ENNReal

theorem closed_band_volume_integral {ρ σ : Circle → ℝ}
    (hρ : Continuous ρ) (hσ : Continuous σ)
    (hp : ∀ u, 0 < ρ u) (hq : ∀ u, 0 < σ u) (ho : ∀ u, ρ u ≤ σ u) :
    volume (closedBand ρ σ) =
      ∫⁻ θ in Ioo (-Real.pi) Real.pi,
        ENNReal.ofReal (((σ (Circle.exp θ)) ^ 2 - (ρ (Circle.exp θ)) ^ 2) / 2) := by
  classical
  have hB := closed_band_measurable hρ hσ hp hq
  let f : ℂ → ℝ≥0∞ := (closedBand ρ σ).indicator (fun _ => 1)
  let W : ℝ × ℝ → ℝ≥0∞ := fun p =>
    ENNReal.ofReal p.1 * f (Complex.polarCoord.symm p)
  have hf : Measurable f := measurable_const.indicator hB
  have hpolarMap : Measurable (fun p : ℝ × ℝ => Complex.polarCoord.symm p) := by
    simp_rw [Complex.polarCoord_symm_apply]
    fun_prop
  have hW : Measurable W :=
    measurable_fst.ennreal_ofReal.mul (hf.comp hpolarMap)
  have hindicator : (∫⁻ z, f z) = volume (closedBand ρ σ) :=
    lintegral_indicator_one hB
  have hpolar := Complex.lintegral_comp_polarCoord_symm f
  change (∫⁻ p in Ioi (0 : ℝ) ×ˢ Ioo (-Real.pi) Real.pi,
    ENNReal.ofReal p.1 • f (Complex.polarCoord.symm p)) = ∫⁻ z, f z at hpolar
  simp only [smul_eq_mul] at hpolar
  change (∫⁻ p in Ioi (0 : ℝ) ×ˢ Ioo (-Real.pi) Real.pi, W p) = ∫⁻ z, f z at hpolar
  have htonelli :
      (∫⁻ p in Ioi (0 : ℝ) ×ˢ Ioo (-Real.pi) Real.pi, W p) =
        ∫⁻ θ in Ioo (-Real.pi) Real.pi, ∫⁻ r in Ioi (0 : ℝ), W (r, θ) :=
    setLIntegral_prod_symm (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))
      W hW.aemeasurable
  have hsection (θ : ℝ) :
      (∫⁻ r in Ioi (0 : ℝ), W (r, θ)) =
        ENNReal.ofReal (((σ (Circle.exp θ)) ^ 2 - (ρ (Circle.exp θ)) ^ 2) / 2) := by
    calc
      (∫⁻ r in Ioi (0 : ℝ), W (r, θ)) =
          ∫⁻ r in Ioi (0 : ℝ), ENNReal.ofReal r *
            (Icc (ρ (Circle.exp θ)) (σ (Circle.exp θ))).indicator
              (fun _ : ℝ => (1 : ℝ≥0∞)) r := by
        apply setLIntegral_congr_fun measurableSet_Ioi
        intro r hr
        dsimp only [W, f]
        have hm := polar_band_mem hp hq (θ := θ) hr
        by_cases hi : r ∈ Icc (ρ (Circle.exp θ)) (σ (Circle.exp θ))
        · simp only [Set.indicator_of_mem hi, Set.indicator_of_mem (hm.mpr hi)]
        · have hn : Complex.polarCoord.symm (r, θ) ∉ closedBand ρ σ :=
            fun hz => hi (hm.mp hz)
          simp only [Set.indicator_of_notMem hi, Set.indicator_of_notMem hn]
      _ = _ := lintegral_weighted_indicator_Ioi (hp (Circle.exp θ)) (ho (Circle.exp θ))
  calc
    volume (closedBand ρ σ) = ∫⁻ z, f z := hindicator.symm
    _ = ∫⁻ p in Ioi (0 : ℝ) ×ˢ Ioo (-Real.pi) Real.pi, W p := hpolar.symm
    _ = ∫⁻ θ in Ioo (-Real.pi) Real.pi, ∫⁻ r in Ioi (0 : ℝ), W (r, θ) := htonelli
    _ = _ := setLIntegral_congr_fun measurableSet_Ioo (fun θ _ => hsection θ)

end ABCFlow.RadialGeometry

