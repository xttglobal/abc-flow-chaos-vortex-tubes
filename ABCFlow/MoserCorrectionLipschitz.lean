/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCorrectionDerivative
import Mathlib.Analysis.Calculus.MeanValue

/-! Explicit strip-disk geometry and a uniform Lipschitz bound for the actual
vector correction, with all moving parameter Cauchy disks justified. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological

def polydomain (a b : ℝ) (c : ℂ) : Set (ℂ × ℂ) := strip a×ˢMetric.ball c b

theorem polydomain_open (a b : ℝ) (c : ℂ) : IsOpen (polydomain a b c) :=
  (strip_open a).prod Metric.isOpen_ball

theorem polydomain_convex (a b : ℝ) (c : ℂ) : Convex ℝ (polydomain a b c) := by
  have he : strip a=Complex.imLm ⁻¹' Set.Ioo (-a) a := by
    ext z
    change |z.im|<a ↔ -a<z.im ∧ z.im<a
    exact abs_lt
  unfold polydomain
  rw [he]
  exact ((convex_Ioo (-a) a).linear_preimage Complex.imLm).prod (convex_ball c b)

theorem closedBall_subset_polydomain {a b A B ρ : ℝ} {c : ℂ} {p : ℂ × ℂ}
    (hp : p∈polydomain a b c) (ha : ρ≤A-a) (hb : ρ≤B-b) :
    Metric.closedBall p ρ⊆polydomain A B c := by
  intro w hw
  have hd : ‖w-p‖≤ρ := by simpa only [Metric.mem_closedBall,dist_eq_norm] using hw
  have hx : w.1∈Metric.closedBall p.1 ρ := by
    rw [Metric.mem_closedBall,dist_eq_norm]
    exact (norm_fst_le (w-p)).trans hd
  have hy : dist w.2 p.2≤ρ := by
    rw [dist_eq_norm]
    exact (norm_snd_le (w-p)).trans hd
  constructor
  · have hi := im_bound_of_mem_closedBall (le_refl |p.1.im|) hx
    have hp₁ : |p.1.im|<a := hp.1
    change |w.1.im|<A
    linarith
  · have hp₂ : dist p.2 c<b := hp.2
    have hd₂ := dist_triangle w.2 p.2 c
    change dist w.2 c<B
    linarith

theorem moving_parameter_disk {P : Set ℂ} {c y : ℂ} {b η : ℝ}
    (hball : Metric.closedBall c (b+η)⊆P) (hy : y∈Metric.ball c b) :
    Metric.closedBall y η⊆P := by
  apply Set.Subset.trans _ hball
  apply Metric.closedBall_subset_closedBall'
  have hh : dist y c<b := hy
  linarith

theorem correction_lipschitz {f g : (ℂ × ℂ) → ℂ}
    {ω γ r s t b Kf Kg C η : ℝ} {c : ℂ} {P : Set ℂ} {κ : ℝ≥0}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hη : 0<η) (hball : Metric.closedBall c (b+η)⊆P)
    (hbound : correctionDerivativeBound Kf Kg C γ r s t η≤(κ : ℝ)) :
    LipschitzOnWith κ (correction f g ω γ) (polydomain t b c) := by
  have hreg := correction_contDiffOn (γ := γ) hf hg hP hc hs hsr hw₁
  have hdisc (p : ℂ × ℂ) (hp : p∈polydomain t b c) : Metric.closedBall p.2 η⊆P :=
    moving_parameter_disk hball hp.2
  apply Convex.lipschitzOnWith_of_nnnorm_fderiv_le (𝕜 := ℂ)
  · intro p hp
    have hy : p.2∈P := hdisc p hp (Metric.mem_closedBall_self hη.le)
    exact hreg.differentiableOn_one.differentiableAt
      (((strip_open s).prod hP).mem_nhds ⟨lt_trans hp.1 hts,hy⟩)
  · intro p hp
    exact (correction_fderiv_norm hf hg hP hc hs hts hsr hw₁ hw₂ hp.1.le hη (hdisc p hp)).trans hbound
  · exact polydomain_convex t b c

end ABCFlow.Moser

