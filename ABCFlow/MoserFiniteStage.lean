/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserFinitePrefix
import ABCFlow.MoserResidualInputs

/-! Canonical current inputs use the literal residuals of the current map.
Finite original-map geometry supplies zeros before next inputs are emitted. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.Moser
open Cohomological NearIdentity RealPair

abbrev domainSequence (a b : ℕ → ℝ) (c : ℝ) : ℕ → Set (ℂ × ℂ) :=
  fun j => polydomain (a j) (b j) (c : ℂ)

structure AnalyticStage (r R t b d : ℕ → ℝ) (c ν γ : ℝ) (κ : ℕ → ℝ≥0)
    (Bu Bv : ℕ → ℝ) (K : ℂ → ℂ) (n : ℕ) extends
    GeometryPrefix (domainSequence t b c) (domainSequence r R c) κ Bu Bv K n where
  angular : StripFamily (angularResidual (M n) ν γ) (r n) (d n) (Metric.ball (c : ℂ) (R n))
  radial : StripFamily (radialResidual (M n)) (r n) (d n) (Metric.ball (c : ℂ) (R n))
  angular_real : RealOn (angularResidual (M n) ν γ) (polydomain (r n) (R n) (c : ℂ))
  radial_real : RealOn (radialResidual (M n)) (polydomain (r n) (R n) (c : ℂ))

theorem GeometryPrefix.radial_zeros {r R t b : ℕ → ℝ} {c ε : ℝ}
    {κ : ℕ → ℝ≥0} {Bu Bv : ℕ → ℝ} {K : ℂ → ℂ} {n : ℕ}
    (P : GeometryPrefix (domainSequence t b c) (domainSequence r R c) κ Bu Bv K n)
    (hr : 0<r n) (ht : 0<t n) (hκ : lipBudget κ n<1)
    (hB : (∑ i∈Finset.range n, Bv i)≤c-b n)
    (hε : c+R n+(∑ i∈Finset.range n, Bv i)≤ε)
    (hinter : ∀ ρ : Circle → ℝ, Continuous ρ → (∀ w, 0<ρ w) → (∀ w, ρ w<ε) →
      (RadialGeometry.graph ρ∩K '' RadialGeometry.graph ρ).Nonempty)
    (hM : Set.MapsTo (P.M n) (domainSequence r R c n) (domainSequence t b c n))
    (hMr : ∀ p∈domainSequence r R c n, imagPart p=0 → imagPart (P.M n p)=0) :
    ∀ y : ℝ, |y-c|<R n → ∃ x : ℝ, radialResidual (P.M n) ((x : ℂ),(y : ℂ))=0 := by
  intro y hy
  have hyball : (y : ℂ)∈Metric.ball (c : ℂ) (R n) := by
    simpa only [Metric.mem_ball,dist_eq_norm,← Complex.ofReal_sub,Complex.norm_real,
      Real.norm_eq_abs] using hy
  have hcurve (x : ℝ) : ((x : ℂ),(y : ℂ))∈domainSequence r R c n :=
    ⟨by simpa [strip] using hr,hyball⟩
  have heps : y+(∑ i∈Finset.range n, Bv i)<ε := by
    have hyc := (abs_lt.mp hy).2
    linarith
  exact prefix_two_domain_radial_zero n P.sub P.mapC P.mapD P.real P.inj P.deck
    P.lip P.bounds P.chart P.conjugacy hinter hκ ht hB heps hcurve
    (fun x => hM (hcurve x)) (fun x => hMr _ (hcurve x) (real_point x y))

theorem residual_common_inputs {N : (ℂ × ℂ) → ℂ × ℂ} {g : (ℂ × ℂ) → ℂ}
    {α β c ν γ Q D : ℝ} (hα : 0<α) (hβ : 0<β)
    (hN : ContDiffOn ℂ 1 N (polydomain α β (c : ℂ)))
    (hdeck : ∀ p∈polydomain α β (c : ℂ), N (translate (2*Real.pi) p)=translate (2*Real.pi) (N p))
    (hreal : ∀ p∈polydomain α β (c : ℂ), imagPart p=0 → imagPart (N p)=0)
    (hres : ∀ p∈polydomain α β (c : ℂ), ‖driftResidual N ν γ (radialMeanAffine g (c : ℂ)) p‖≤Q)
    (hzero : ∀ y : ℝ, |y-c|<β → ∃ x : ℝ, radialResidual N ((x : ℂ),(y : ℂ))=0)
    (hQD : 4*Q≤D) :
    StripFamily (angularResidual N ν γ) α D (Metric.ball (c : ℂ) β) ∧
    StripFamily (radialResidual N) α D (Metric.ball (c : ℂ) β) ∧
    RealOn (angularResidual N ν γ) (polydomain α β (c : ℂ)) ∧
    RealOn (radialResidual N) (polydomain α β (c : ℂ)) := by
  have hb (p : ℂ × ℂ) (hp : p∈polydomain α β (c : ℂ)) :
      ‖angularResidual N ν γ p‖≤D ∧ ‖radialResidual N p‖≤D := by
    have hh := (residual_bound_of_radial_zeros hα hβ hres hzero hp).trans hQD
    exact ⟨(norm_fst_le _).trans hh,(norm_snd_le _).trans hh⟩
  have hfam := residual_families hN hdeck hb
  have hr := residual_real (ν := ν) (γ := γ) hreal
  exact ⟨hfam.1,hfam.2,hr.1,hr.2⟩

end ABCFlow.Moser

