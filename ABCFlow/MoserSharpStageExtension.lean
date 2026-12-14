/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserFiniteStage
import ABCFlow.MoserSharpAllocatedStep
import ABCFlow.MoserCorrectionControl

/-! Extend an actual finite stage using the sharp three-term
contraction gate, preserving the same inverse and original-map geometry.
The accumulated radial zeros are derived after appending the new chart. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.Moser
open Cohomological NearIdentity RealPair

theorem AnalyticStage.extend_sharp {r R t b d : ℕ → ℝ} {c ν γ ω C q ε : ℝ}
    {κ : ℕ → ℝ≥0} {Bu Bv : ℕ → ℝ} {K : ℂ → ℂ} {n : ℕ}
    (S : AnalyticStage r R t b d c ν γ κ Bu Bv K n)
    (hc : RotationEstimate ω C) (hγ : γ≠0) (hω : ω=ν+γ*c)
    (hq : 0<q) (hq1 : q≤1) (hr : 0<r (n+1))
    (hR : 0<R n) (hR1 : R n≤1) (hβ : 0<R (n+1)) (hβR : R (n+1)≤R n/8)
    (hrstep : r (n+1)=r n-8*q) (htstep : t (n+1)=r n-2*q) (hbstep : b (n+1)=R n/2)
    (hwidth : (1+|γ|)*R n≤8*q) (hsmall : coefficientBudget C γ q*d n≤R n/16)
    (hκstep : (κ n : ℝ)=5*coefficientBudget C γ q*d n/R n)
    (hBu : coefficientBudget C γ q*d n≤Bu n) (hBv : coefficientBudget C γ q*d n≤Bv n)
    (hcontract : 8*|γ| *coefficientBudget C γ q*d n*R (n+1)+
      144*coefficientBudget C γ q*(d n)^2/R n+
      48*d n*(R (n+1)/R n)^2≤d (n+1))
    (hκtotal : lipBudget κ (n+1)<1)
    (hBtotal : (∑ i∈Finset.range (n+1), Bv i)≤c-b (n+1))
    (hε : c+R (n+1)+(∑ i∈Finset.range (n+1), Bv i)≤ε)
    (hinter : ∀ ρ : Circle → ℝ, Continuous ρ → (∀ w, 0<ρ w) → (∀ w, ρ w<ε) →
      (RadialGeometry.graph ρ∩K '' RadialGeometry.graph ρ).Nonempty) :
    ∃ (S' : AnalyticStage r R t b d c ν γ κ Bu Bv K (n+1))
      (e : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ)),
      (∀ j<n, S'.H j=S.H j) ∧ (∀ j≤n, S'.M j=S.M j) ∧
      S'.H n=correction (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ω γ ∧
      S'.M (n+1)=conjugate e (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ν γ ∧
      e.source=domainSequence t b c (n+1) ∧
      (e : (ℂ × ℂ) → ℂ × ℂ)=changeMap (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ω γ := by
  let f := angularResidual (S.M n) ν γ
  let g := radialResidual (S.M n)
  have hf : StripFamily f (r n) (d n) (Metric.ball (c : ℂ) (R n)) := S.angular
  have hg : StripFamily g (r n) (d n) (Metric.ball (c : ℂ) (R n)) := S.radial
  have hfr : RealOn f (domainSequence r R c n) := S.angular_real
  have hgr : RealOn g (domainSequence r R c n) := S.radial_real
  have hrnew : 0<r n-8*q := by rwa [hrstep] at hr
  obtain ⟨kap,ell,e,hkap,hell,hkaplt,he,hsource,hUmap,hNmap,hNreg,hmajor,hdata⟩ :=
    allocated_symmetric_step_sharp hf hg hfr hgr hc hq hq1 hrnew hR hR1 hβ hβR
      le_rfl le_rfl hγ hω hwidth hsmall
  have hkap' : kap=κ n := NNReal.coe_injective (hkap.trans hκstep.symm)
  subst kap
  let H := correction f g ω γ
  let N := conjugate e f g ν γ
  let Q := sharpResidualBound (d n) (d n) C γ (r n) (r n-q) (r n-2*q)
    (R n/2) (R n/4) (R (n+1)) (κ n) ell
  have hC : domainSequence t b c (n+1)=polydomain (r n-2*q) (R n/2) (c : ℂ) := by
    dsimp [domainSequence]; rw [htstep,hbstep]
  have hD : domainSequence r R c (n+1)=polydomain (r n-8*q) (R (n+1)) (c : ℂ) := by
    dsimp [domainSequence]; rw [hrstep]
  have hesource : e.source=domainSequence t b c (n+1) := hsource.trans hC.symm
  have hsub : domainSequence r R c (n+1)⊆domainSequence t b c (n+1) := by
    rw [hC,hD]
    exact polydomain_mono (by linarith) (by linarith)
  have hU : Set.MapsTo (perturb H) (domainSequence t b c (n+1)) (domainSequence r R c n) := by
    rw [← hesource]
    exact hUmap
  have hN : Set.MapsTo N (domainSequence r R c (n+1)) (domainSequence t b c (n+1)) := by
    rw [hD,← hesource]
    exact hNmap
  have hcontrol := allocated_correction_control hf hg hfr hgr hc hq hq1 hrnew hR hR1
    le_rfl le_rfl hκstep
  have hL : LipschitzOnWith (κ n) H (domainSequence t b c (n+1)) := by
    rw [hC]; exact hcontrol.1
  have hbnd : ∀ p∈domainSequence t b c (n+1), ‖(H p).1‖≤Bu n ∧ ‖(H p).2‖≤Bv n := by
    intro p hp
    rw [hC] at hp
    exact ⟨((hcontrol.2.1 p hp).1).trans hBu,((hcontrol.2.1 p hp).2).trans hBv⟩
  have hHreal : ∀ p∈domainSequence t b c (n+1), imagPart p=0 → imagPart (H p)=0 := by
    rw [hC]; exact hcontrol.2.2.1
  have hHreg : ContDiffOn ℂ 1 H (domainSequence t b c (n+1)) := by
    rw [hC]; exact hcontrol.2.2.2.2
  have hinj : Set.InjOn (perturb H) (domainSequence t b c (n+1)) := by
    change Set.InjOn (changeMap f g ω γ) (domainSequence t b c (n+1))
    rw [← he,← hesource]
    exact e.injOn
  have hconj : ∀ p∈domainSequence r R c (n+1), imagPart p=0 →
      perturb H (N p)=S.M n (perturb H p) := by
    intro p hp _
    rw [hD] at hp
    have hh := (hdata p hp).1
    change changeMap f g ω γ (N p)=S.M n (changeMap f g ω γ p)
    rw [← twistMap_residuals (S.M n) ν γ]
    exact hh
  obtain ⟨P,hHold,hMold,hHnew,hMnew⟩ := S.toGeometryPrefix.append H N hsub
    (fun p hp => S.sub n le_rfl (hU hp)) (fun p hp => hU (hsub hp)) hHreal hinj
    (fun k p _ => hcontrol.2.2.2.1 k p) hL hbnd hHreg hconj
  have hNreal : ∀ p∈domainSequence r R c (n+1), imagPart p=0 → imagPart (N p)=0 := by
    intro p hp hpr
    rw [hD] at hp
    exact (hdata p hp).2.2.1 hpr
  have ht : 0<t (n+1) := by rw [htstep]; linarith
  have hzeros := P.radial_zeros hr ht hκtotal hBtotal hε hinter
    (by rw [hMnew]; exact hN) (by rw [hMnew]; exact hNreal)
  rw [hMnew] at hzeros
  have hres : ∀ p∈polydomain (r (n+1)) (R (n+1)) (c : ℂ),
      ‖driftResidual N ν γ (radialMeanAffine g (c : ℂ)) p‖≤Q := by
    intro p hp
    rw [hrstep] at hp
    exact (hdata p hp).2.1
  have hnext := residual_common_inputs (N := N) (g := g) (ν := ν) (γ := γ) (Q := Q) hr hβ
    (by rw [hrstep]; exact hNreg)
    (fun p hp => by rw [hrstep] at hp; exact (hdata p hp).2.2.2)
    hNreal hres hzeros (hmajor.trans hcontract)
  have hnext' :
      StripFamily (angularResidual (P.M (n+1)) ν γ) (r (n+1)) (d (n+1)) (Metric.ball (c : ℂ) (R (n+1))) ∧
      StripFamily (radialResidual (P.M (n+1))) (r (n+1)) (d (n+1)) (Metric.ball (c : ℂ) (R (n+1))) ∧
      RealOn (angularResidual (P.M (n+1)) ν γ) (domainSequence r R c (n+1)) ∧
      RealOn (radialResidual (P.M (n+1))) (domainSequence r R c (n+1)) := by
    rw [hMnew]; exact hnext
  exact ⟨{
    toGeometryPrefix := P
    angular := hnext'.1
    radial := hnext'.2.1
    angular_real := hnext'.2.2.1
    radial_real := hnext'.2.2.2
  },e,hHold,hMold,hHnew,hMnew,hesource,he⟩

end ABCFlow.Moser

