/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserLinearBounds
import ABCFlow.JointFourierC1

/-! Actual parameter families of coupled corrections. Joint C1 is preserved
by each solve, and parameter derivative bounds use explicit retained disks. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

structure StripFamily (f : (ℂ × ℂ) → ℂ) (r K : ℝ) (P : Set ℂ) : Prop where
  regularity : ContDiffOn ℂ 1 f (strip r×ˢP)
  periodic : ∀ y∈P, ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ),y)=f (z,y)
  bound : ∀ z∈strip r, ∀ y∈P, ‖f (z,y)‖≤K

def solveFamily (f : (ℂ × ℂ) → ℂ) (ω : ℝ) (p : ℂ × ℂ) : ℂ :=
  solve (fun z => f (z,p.2)) ω p.1

def familyU (f g : (ℂ × ℂ) → ℂ) (ω γ : ℝ) (p : ℂ × ℂ) : ℂ :=
  correctionU (fun z => f (z,p.2)) (fun z => g (z,p.2)) ω γ p.1

def familyV (f g : (ℂ × ℂ) → ℂ) (ω γ : ℝ) (p : ℂ × ℂ) : ℂ :=
  correctionV (fun z => f (z,p.2)) (fun z => g (z,p.2)) ω γ p.1

theorem StripFamily.slice {f : (ℂ × ℂ) → ℂ} {r K : ℝ} {P : Set ℂ}
    (h : StripFamily f r K P) {y : ℂ} (hy : y∈P) :
    StripInput (fun z => f (z,y)) r K :=
  ⟨actual_angle_slice_differentiable h.regularity hy,h.periodic y hy,
    fun z hz => h.bound z hz y hy⟩

theorem StripFamily.solve_contDiffOn {f : (ℂ × ℂ) → ℂ} {r K C ω : ℝ} {P : Set ℂ}
    (h : StripFamily f r K P) (hr : 0<r) (hP : IsOpen P) (hc : RotationEstimate ω C) :
    ContDiffOn ℂ 1 (solveFamily f ω) (strip r×ˢP) :=
  actual_joint_solution_contDiffOn hr hP h.regularity h.periodic h.bound hc.nonneg hc.inverse_bound

theorem StripFamily.solve_input {f : (ℂ × ℂ) → ℂ} {r s K C ω : ℝ} {P : Set ℂ}
    (h : StripFamily f r K P) (hr : 0<r) (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hsr : s<r) (hw : r-s≤1) :
    StripFamily (solveFamily f ω) s (valueLoss K C (r-s)) P := by
  refine ⟨(h.solve_contDiffOn hr hP hc).mono (fun p hp => ⟨lt_trans hp.1 hsr,hp.2⟩),?_,?_⟩
  · intro y _ z _
    exact solution_periodic _ _ z
  · intro z hz y hy
    exact ((h.slice hy).solve_input hr hc hsr hw).bound z hz

theorem family_correction_contDiffOn {f g : (ℂ × ℂ) → ℂ}
    {ω γ r s Kf Kg C : ℝ} {P : Set ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hP : IsOpen P) (hc : RotationEstimate ω C) (hs : 0<s) (hsr : s<r) (hw : r-s≤1) :
    ContDiffOn ℂ 1 (familyU f g ω γ) (strip s×ˢP) ∧
    ContDiffOn ℂ 1 (familyV f g ω γ) (strip s×ˢP) := by
  have hr := hs.trans hsr
  have hsub : strip s×ˢP⊆strip r×ˢP := fun p hp => ⟨lt_trans hp.1 hsr,hp.2⟩
  have hF := (hf.solve_contDiffOn hr hP hc).mono hsub
  have hG := (hg.solve_contDiffOn hr hP hc).mono hsub
  have hGG := (hg.solve_input hr hP hc hsr hw).solve_contDiffOn hs hP hc
  have hm : ContDiffOn ℂ 1 (fun y => mean (fun z => f (z,y))) P :=
    (actual_coefficient_parameter_analytic hr hP hf.regularity 0).contDiffOn_of_completeSpace
  have hmS : ContDiffOn ℂ 1 (fun p : ℂ × ℂ => mean (fun z => f (z,p.2))) (strip s×ˢP) :=
    hm.comp contDiffOn_snd (fun _ hp => hp.2)
  exact ⟨hF.add (contDiffOn_const.mul hGG),(hmS.neg.div_const (γ : ℂ)).add hG⟩

theorem family_parameter_deriv_bounds {f g : (ℂ × ℂ) → ℂ}
    {ω γ r s t Kf Kg C η : ℝ} {P : Set ℂ} {z y : ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hz : |z.im|≤t) (hη : 0<η) (hball : Metric.closedBall y η⊆P) :
    ‖deriv (fun w => familyU f g ω γ (z,w)) y‖≤
      (valueLoss Kf C (r-s)+|γ| * valueLoss (valueLoss Kg C (r-s)) C (s-t))/η ∧
    ‖deriv (fun w => familyV f g ω γ (z,w)) y‖≤
      (Kf/|γ|+valueLoss Kg C (r-s))/η := by
  have hh := family_correction_contDiffOn (γ := γ) hf hg hP hc hs hsr hw₁
  have hzs : z∈strip s := hz.trans_lt hts
  have hmap : Set.MapsTo (fun w : ℂ => (z,w)) (closure (Metric.ball y η)) (strip s×ˢP) :=
    fun w hw => ⟨hzs,hball (Metric.closure_ball_subset_closedBall hw)⟩
  have hU : DifferentiableOn ℂ (fun w => familyU f g ω γ (z,w))
      (closure (Metric.ball y η)) := hh.1.differentiableOn_one.comp
    ((differentiable_const z).prodMk differentiable_id).differentiableOn hmap
  have hV : DifferentiableOn ℂ (fun w => familyV f g ω γ (z,w))
      (closure (Metric.ball y η)) := hh.2.differentiableOn_one.comp
    ((differentiable_const z).prodMk differentiable_id).differentiableOn hmap
  have hb (w : ℂ) (hw : w∈Metric.sphere y η) :=
    correction_bounds (hf.slice (hball (Metric.sphere_subset_closedBall hw)))
      (hg.slice (hball (Metric.sphere_subset_closedBall hw))) hc hs hts hsr hw₁ hw₂ (γ := γ) hz
  exact ⟨Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hη hU.diffContOnCl
    (fun w hw => (hb w hw).1),
    Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hη hV.diffContOnCl
      (fun w hw => (hb w hw).2.1)⟩

end ABCFlow.Cohomological

