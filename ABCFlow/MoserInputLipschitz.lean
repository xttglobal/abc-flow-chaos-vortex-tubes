/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCorrectionLipschitz

/-! Cauchy bounds for the original perturbation, with actual closed disks
contained in the original open domains, followed by convex mean value. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Cohomological
open Moser

theorem StripFamily.partial_deriv_bounds {f : (ℂ × ℂ) → ℂ}
    {r A K δ η : ℝ} {P : Set ℂ} {z y : ℂ}
    (hf : StripFamily f r K P) (hz : z∈strip A)
    (hδ : 0<δ) (hwidth : A+δ≤r) (hη : 0<η) (hdisc : Metric.closedBall y η⊆P) :
    ‖deriv (fun w => f (w,y)) z‖≤K/δ ∧ ‖deriv (fun w => f (z,w)) y‖≤K/η := by
  have hy : y∈P := hdisc (Metric.mem_closedBall_self hη.le)
  have hzr : z∈strip r := by
    have hz' : |z.im|<A := hz
    change |z.im|<r
    linarith
  have hangle : Metric.closedBall z δ⊆strip r := by
    intro w hw
    have hi := im_bound_of_mem_closedBall (le_refl |z.im|) hw
    have hz' : |z.im|<A := hz
    change |w.im|<r
    linarith
  have hx : DifferentiableOn ℂ (fun w => f (w,y)) (closure (Metric.ball z δ)) :=
    (hf.slice hy).differentiable.mono (fun _ hw => hangle (Metric.closure_ball_subset_closedBall hw))
  have hmap : Set.MapsTo (fun w : ℂ => (z,w)) (closure (Metric.ball y η)) (strip r×ˢP) :=
    fun _ hw => ⟨hzr,hdisc (Metric.closure_ball_subset_closedBall hw)⟩
  have hyder : DifferentiableOn ℂ (fun w => f (z,w)) (closure (Metric.ball y η)) :=
    hf.regularity.differentiableOn_one.comp
      ((differentiable_const z).prodMk differentiable_id).differentiableOn hmap
  exact ⟨Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hδ hx.diffContOnCl
    (fun w hw => hf.bound w (hangle (Metric.sphere_subset_closedBall hw)) y hy),
    Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hη hyder.diffContOnCl
      (fun w hw => hf.bound z hzr w (hdisc (Metric.sphere_subset_closedBall hw)))⟩

end ABCFlow.Cohomological

namespace ABCFlow.Moser
open Cohomological

def inputDerivativeBound (Kf Kg δ η : ℝ) : ℝ := max (Kf/δ+Kf/η) (Kg/δ+Kg/η)

theorem input_differentiable {f g : (ℂ × ℂ) → ℂ} {r A B Kf Kg δ η : ℝ}
    {P : Set ℂ} {c : ℂ} {p : ℂ × ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P) (hP : IsOpen P)
    (hδ : 0<δ) (hwidth : A+δ≤r) (hη : 0<η) (hball : Metric.closedBall c (B+η)⊆P)
    (hp : p∈polydomain A B c) : DifferentiableAt ℂ (fun q => (f q,g q)) p := by
  have hy : p.2∈P := moving_parameter_disk hball hp.2 (Metric.mem_closedBall_self hη.le)
  have hzr : p.1∈strip r := by
    have hx : |p.1.im|<A := hp.1
    change |p.1.im|<r
    linarith
  have hn := ((strip_open r).prod hP).mem_nhds ⟨hzr,hy⟩
  exact (hf.regularity.differentiableOn_one.differentiableAt hn).prodMk
    (hg.regularity.differentiableOn_one.differentiableAt hn)

theorem input_fderiv_bound {f g : (ℂ × ℂ) → ℂ} {r A B Kf Kg δ η : ℝ}
    {P : Set ℂ} {c : ℂ} {p : ℂ × ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P) (hP : IsOpen P)
    (hδ : 0<δ) (hwidth : A+δ≤r) (hη : 0<η) (hball : Metric.closedBall c (B+η)⊆P)
    (hp : p∈polydomain A B c) :
    ‖fderiv ℂ (fun q => (f q,g q)) p‖ ≤ inputDerivativeBound Kf Kg δ η := by
  have hdiff := input_differentiable hf hg hP hδ hwidth hη hball hp
  have hdisc := moving_parameter_disk hball hp.2
  have hbF := hf.partial_deriv_bounds hp.1 hδ hwidth hη hdisc
  have hbG := hg.partial_deriv_bounds hp.1 hδ hwidth hη hdisc
  exact PairDerivative.norm_pair_fderiv_le hdiff.fst hdiff.snd hbF.1 hbF.2 hbG.1 hbG.2

theorem input_lipschitz {f g : (ℂ × ℂ) → ℂ} {r A B Kf Kg δ η : ℝ}
    {P : Set ℂ} {c : ℂ} {ℓ : ℝ≥0}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P) (hP : IsOpen P)
    (hδ : 0<δ) (hwidth : A+δ≤r) (hη : 0<η) (hball : Metric.closedBall c (B+η)⊆P)
    (hbound : inputDerivativeBound Kf Kg δ η≤(ℓ : ℝ)) :
    LipschitzOnWith ℓ (fun q => (f q,g q)) (polydomain A B c) := by
  apply Convex.lipschitzOnWith_of_nnnorm_fderiv_le (𝕜 := ℂ)
  · exact fun _ hp => input_differentiable hf hg hP hδ hwidth hη hball hp
  · exact fun _ hp => (input_fderiv_bound hf hg hP hδ hwidth hη hball hp).trans hbound
  · exact polydomain_convex A B c

end ABCFlow.Moser

