/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreINonlinearQuarter
import ABCFlow.KAMHigherDerivativeScaling
import ABCFlow.KAMReturnEventJet3

/-! Actual cubic reconstruction for core I. The quarter map is the ambient
map already identified from the two reversors. All derivatives below are
derivatives of that actual map, and the square formulas use the same actual
quarter hit. This file does not replace a variable-time return by an ambient
fixed-time map: its final statements identify only the fixed-time source jets
which enter the existing event-time correction. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.CoreIQuarterHigher
open LocalJet CoreINonlinearQuarter
open scoped ContDiff

theorem reversor_affine (r : Bool) (x : Space) :
    quarterReversor r x = quarterReversorLinear r x + quarterReversor r 0 := by
  cases r <;> ext i <;> fin_cases i <;>
    simp [quarterReversor, quarterReversorLinear_apply] <;> ring

theorem reversor_contDiff (r : Bool) (n : ℕ∞) :
    ContDiff ℝ n (quarterReversor r) := by
  have he : quarterReversor r =
      fun x => quarterReversorLinear r x + quarterReversor r 0 :=
    funext (reversor_affine r)
  rw [he]
  exact (quarterReversorLinear r).contDiff.add contDiff_const

theorem reversor_iterated {f : Space → Space} {x : Space} (r : Bool)
    (n : ℕ) (hn : n ≠ 0) (hf : ContDiffAt ℝ n f x) (d : Fin n → Space) :
    iteratedFDeriv ℝ n (quarterReversor r ∘ f) x d =
      quarterReversorLinear r (iteratedFDeriv ℝ n f x d) := by
  have he : quarterReversor r ∘ f =
      (quarterReversorLinear r ∘ f) + (fun _ => quarterReversor r 0) := by
    funext y
    exact reversor_affine r (f y)
  rw [he, iteratedFDeriv_add_apply
    ((quarterReversorLinear r).contDiff.contDiffAt.comp x hf) contDiffAt_const,
    iteratedFDeriv_const_of_ne hn, Pi.zero_apply, add_zero,
    (quarterReversorLinear r).iteratedFDeriv_comp_left hf le_rfl]
  rfl

theorem reversor_second {f : Space → Space} {x : Space} (r : Bool)
    (hf : ContDiffAt ℝ 2 f x) (u v : Space) :
    second (quarterReversor r ∘ f) x u v =
      quarterReversorLinear r (second f x u v) := by
  simpa only [second_eq_iterated] using reversor_iterated r 2 (by decide) hf ![u,v]

theorem reversor_third {f : Space → Space} {x : Space} (r : Bool)
    (hf : ContDiffAt ℝ 3 f x) (w u v : Space) :
    third (quarterReversor r ∘ f) x w u v =
      quarterReversorLinear r (third f x w u v) := by
  simpa only [third_eq_iterated] using reversor_iterated r 3 (by decide) hf ![w,u,v]

theorem reversor_fderiv {f : Space → Space} {x : Space} (r : Bool)
    (hf : DifferentiableAt ℝ f x) (u : Space) :
    fderiv ℝ (quarterReversor r ∘ f) x u =
      quarterReversorLinear r (fderiv ℝ f x u) := by
  rw [fderiv_comp x (quarterReversor_hasFDerivAt r (f x)).differentiableAt hf,
    (quarterReversor_hasFDerivAt r (f x)).fderiv,
    ContinuousLinearMap.comp_apply]

theorem quarterMap_contDiff (t : ℝ) (n : ℕ∞) : ContDiff ℝ n (quarterMap t) := by
  rw [quarterMap_definition]
  exact (reversor_contDiff false n).comp
    ((scaledFlow_contDiff_spatial (-t) n).comp
      ((reversor_contDiff true n).comp (scaledFlow_contDiff_spatial t n)))

def forward (t : ℝ) (x : Space) : Space →L[ℝ] Space := scaledSpatialDerivative t x
def backward (t : ℝ) (x : Space) : Space →L[ℝ] Space :=
  scaledSpatialDerivative (-t) (scaledFlow t x)
def hessian (t : ℝ) (x u v : Space) : Space := second (scaledFlow t) x u v
def cubic (t : ℝ) (x w u v : Space) : Space := third (scaledFlow t) x w u v

theorem flow_fderiv (t : ℝ) (x : Space) :
    fderiv ℝ (scaledFlow t) x = forward t x :=
  (scaledFlow_hasFDerivAt_spatial t x).fderiv

theorem backward_forward (t : ℝ) (x u : Space) : backward t x (forward t x u) = u := by
  have h := congrArg (fun L : Space →L[ℝ] Space => L u)
    (scaledSpatialDerivative_add (-t) t x)
  simpa [backward, forward, scaledSpatialDerivative, ContinuousLinearMap.comp_apply] using h.symm

theorem forward_backward (t : ℝ) (x u : Space) : forward t x (backward t x u) = u := by
  have h := congrArg (fun L : Space →L[ℝ] Space => L u)
    (scaledSpatialDerivative_add t (-t) (scaledFlow t x))
  have hx : scaledFlow (-t) (scaledFlow t x) = x := by
    rw [← scaledFlow_add, neg_add_cancel, scaledFlow_zero]
  rw [add_neg_cancel, hx] at h
  simpa [backward, forward, scaledSpatialDerivative, ContinuousLinearMap.comp_apply] using h.symm

/-- The inverse Hessian uses only forward quarter derivatives and the actual
inverse of the first derivative; no backward integration is required. -/
def inverseH (t : ℝ) (x u v : Space) : Space :=
  -backward t x (hessian t x (backward t x u) (backward t x v))

/-- Ordered cubic inverse rule, including all three Hessian cross terms. -/
def inverseK (t : ℝ) (x w u v : Space) : Space :=
  -backward t x (cubic t x (backward t x w) (backward t x u) (backward t x v) +
    hessian t x (inverseH t x w u) (backward t x v) +
    hessian t x (backward t x u) (inverseH t x w v) +
    hessian t x (backward t x w) (inverseH t x u v))

theorem inverseH_eq (t : ℝ) (x u v : Space) :
    second (scaledFlow (-t)) (scaledFlow t x) u v = inverseH t x u v := by
  have he : scaledFlow t ∘ scaledFlow (-t) = id := by
    funext y
    simp [← scaledFlow_add]
  have hx : scaledFlow (-t) (scaledFlow t x) = x := by
    rw [← scaledFlow_add, neg_add_cancel, scaledFlow_zero]
  have h := second_comp (scaledFlow_contDiff_spatial t 2).contDiffAt
    (scaledFlow_contDiff_spatial (-t) 2).contDiffAt u v (x := scaledFlow t x)
  rw [he, hx] at h
  simp only [flow_fderiv] at h
  have hz : second (id : Space → Space) (scaledFlow t x) u v = 0 := by
    have hid : fderiv ℝ (id : Space → Space) =
        fun _ => ContinuousLinearMap.id ℝ Space := funext fun y => fderiv_id
    rw [second, hid]
    simp
  rw [hz] at h
  have hh := congrArg (backward t x) h
  change (backward t x) 0 = (backward t x)
    (hessian t x (backward t x u) (backward t x v) +
      forward t x (second (scaledFlow (-t)) (scaledFlow t x) u v)) at hh
  rw [map_zero, map_add, backward_forward] at hh
  unfold inverseH
  exact eq_neg_of_add_eq_zero_right hh.symm

theorem inverseK_eq (t : ℝ) (x w u v : Space) :
    third (scaledFlow (-t)) (scaledFlow t x) w u v = inverseK t x w u v := by
  have he : scaledFlow t ∘ scaledFlow (-t) = id := by
    funext y
    simp [← scaledFlow_add]
  have hx : scaledFlow (-t) (scaledFlow t x) = x := by
    rw [← scaledFlow_add, neg_add_cancel, scaledFlow_zero]
  have h := third_comp (scaledFlow_contDiff_spatial t 3).contDiffAt
    (scaledFlow_contDiff_spatial (-t) 3).contDiffAt w u v (x := scaledFlow t x)
  rw [he, hx] at h
  simp only [flow_fderiv, inverseH_eq] at h
  have hz : third (id : Space → Space) (scaledFlow t x) w u v = 0 := by
    have hid : fderiv ℝ (id : Space → Space) =
        fun _ => ContinuousLinearMap.id ℝ Space := funext fun y => fderiv_id
    have hzero : fderiv ℝ (fun _ : Space => ContinuousLinearMap.id ℝ Space) =
        fun _ => (0 : Space →L[ℝ] (Space →L[ℝ] Space)) := by
      funext y
      simp
    rw [third, hid, hzero]
    simp
  rw [hz] at h
  have hh := congrArg (backward t x) h
  change (backward t x) 0 = (backward t x)
    ((cubic t x (backward t x w) (backward t x u) (backward t x v) +
      hessian t x (inverseH t x w u) (backward t x v) +
      hessian t x (backward t x u) (inverseH t x w v) +
      hessian t x (backward t x w) (inverseH t x u v)) +
      forward t x (third (scaledFlow (-t)) (scaledFlow t x) w u v)) at hh
  rw [map_zero, map_add, backward_forward] at hh
  unfold inverseK
  exact eq_neg_of_add_eq_zero_right hh.symm

def quarterA (t : ℝ) (x u : Space) : Space :=
  quarterReversorLinear false (backward t x (quarterReversorLinear true (forward t x u)))
def quarterH (t : ℝ) (x u v : Space) : Space :=
  quarterReversorLinear false
    (inverseH t x (quarterReversorLinear true (forward t x u))
      (quarterReversorLinear true (forward t x v)) +
      backward t x (quarterReversorLinear true (hessian t x u v)))
def quarterK (t : ℝ) (x w u v : Space) : Space :=
  quarterReversorLinear false
    (inverseK t x (quarterReversorLinear true (forward t x w))
      (quarterReversorLinear true (forward t x u))
      (quarterReversorLinear true (forward t x v)) +
    inverseH t x (quarterReversorLinear true (hessian t x w u))
      (quarterReversorLinear true (forward t x v)) +
    inverseH t x (quarterReversorLinear true (forward t x u))
      (quarterReversorLinear true (hessian t x w v)) +
    inverseH t x (quarterReversorLinear true (forward t x w))
      (quarterReversorLinear true (hessian t x u v)) +
    backward t x (quarterReversorLinear true (cubic t x w u v)))

theorem quarterA_eq (t : ℝ) (x u : Space)
    (hq : quarterReversor true (scaledFlow t x) = scaledFlow t x) :
    fderiv ℝ (quarterMap t) x u = quarterA t x u := by
  rw [quarterMap_definition, reversor_fderiv false
    (((scaledFlow_contDiff_spatial (-t) 1).comp
      ((reversor_contDiff true 1).comp (scaledFlow_contDiff_spatial t 1))).differentiable
        (by norm_num) x)]
  rw [fderiv_comp x (scaledFlow_hasFDerivAt_spatial (-t) _).differentiableAt
    (((reversor_contDiff true 1).comp (scaledFlow_contDiff_spatial t 1)).differentiable
      (by norm_num) x), ContinuousLinearMap.comp_apply,
    reversor_fderiv true (scaledFlow_hasFDerivAt_spatial t x).differentiableAt,
    Function.comp_apply, hq, flow_fderiv, flow_fderiv]
  rfl

theorem quarterH_eq (t : ℝ) (x u v : Space)
    (hq : quarterReversor true (scaledFlow t x) = scaledFlow t x) :
    second (quarterMap t) x u v = quarterH t x u v := by
  rw [quarterMap_definition, reversor_second false
    (((scaledFlow_contDiff_spatial (-t) 2).comp
      ((reversor_contDiff true 2).comp (scaledFlow_contDiff_spatial t 2))).contDiffAt),
    second_comp (scaledFlow_contDiff_spatial (-t) 2).contDiffAt
      (((reversor_contDiff true 2).comp (scaledFlow_contDiff_spatial t 2)).contDiffAt),
    reversor_second true (scaledFlow_contDiff_spatial t 2).contDiffAt,
    reversor_fderiv true (scaledFlow_hasFDerivAt_spatial t x).differentiableAt,
    reversor_fderiv true (scaledFlow_hasFDerivAt_spatial t x).differentiableAt,
    Function.comp_apply, hq, inverseH_eq]
  simp only [flow_fderiv]
  rfl

theorem quarterK_eq (t : ℝ) (x w u v : Space)
    (hq : quarterReversor true (scaledFlow t x) = scaledFlow t x) :
    third (quarterMap t) x w u v = quarterK t x w u v := by
  rw [quarterMap_definition, reversor_third false
    (((scaledFlow_contDiff_spatial (-t) 3).comp
      ((reversor_contDiff true 3).comp (scaledFlow_contDiff_spatial t 3))).contDiffAt),
    third_comp (scaledFlow_contDiff_spatial (-t) 3).contDiffAt
      (((reversor_contDiff true 3).comp (scaledFlow_contDiff_spatial t 3)).contDiffAt)]
  simp only [reversor_second true (scaledFlow_contDiff_spatial t 2).contDiffAt,
    reversor_third true (scaledFlow_contDiff_spatial t 3).contDiffAt,
    reversor_fderiv true (scaledFlow_hasFDerivAt_spatial t x).differentiableAt,
    Function.comp_apply, hq, inverseH_eq, inverseK_eq, flow_fderiv]
  rfl

/-- Squaring the actual fixed-point quarter map reconstructs the full-period
Hessian. The two occurrences of the quarter map use the same time and point. -/
theorem full_second (b t : ℝ)
    (hx : scaledFlow t (chart .i ![0,b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0,b]) 2 = 1/2) (u v : Space) :
    second (scaledFlow (4*t)) (chart .i ![0,b]) u v =
      second (quarterMap t) (chart .i ![0,b])
        (fderiv ℝ (quarterMap t) (chart .i ![0,b]) u)
        (fderiv ℝ (quarterMap t) (chart .i ![0,b]) v) +
      fderiv ℝ (quarterMap t) (chart .i ![0,b])
        (second (quarterMap t) (chart .i ![0,b]) u v) := by
  have h := second_comp (quarterMap_contDiff t 2).contDiffAt
    (quarterMap_contDiff t 2).contDiffAt u v (x := chart .i ![0,b])
  rw [quarterMap_square_function, quarterMap_fixed b t hx hz] at h
  have hd : fderiv ℝ (fun x => scaledFlow (4*t) x - scaledDeck (winding .i)) =
      fderiv ℝ (scaledFlow (4*t)) := funext fun x => fderiv_sub_const _
  simpa only [second, hd] using h

theorem full_third (b t : ℝ)
    (hx : scaledFlow t (chart .i ![0,b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0,b]) 2 = 1/2) (w u v : Space) :
    third (scaledFlow (4*t)) (chart .i ![0,b]) w u v =
      third (quarterMap t) (chart .i ![0,b])
        (fderiv ℝ (quarterMap t) (chart .i ![0,b]) w)
        (fderiv ℝ (quarterMap t) (chart .i ![0,b]) u)
        (fderiv ℝ (quarterMap t) (chart .i ![0,b]) v) +
      second (quarterMap t) (chart .i ![0,b])
        (second (quarterMap t) (chart .i ![0,b]) w u)
        (fderiv ℝ (quarterMap t) (chart .i ![0,b]) v) +
      second (quarterMap t) (chart .i ![0,b])
        (fderiv ℝ (quarterMap t) (chart .i ![0,b]) u)
        (second (quarterMap t) (chart .i ![0,b]) w v) +
      second (quarterMap t) (chart .i ![0,b])
        (fderiv ℝ (quarterMap t) (chart .i ![0,b]) w)
        (second (quarterMap t) (chart .i ![0,b]) u v) +
      fderiv ℝ (quarterMap t) (chart .i ![0,b])
        (third (quarterMap t) (chart .i ![0,b]) w u v) := by
  have h := third_comp (quarterMap_contDiff t 3).contDiffAt
    (quarterMap_contDiff t 3).contDiffAt w u v (x := chart .i ![0,b])
  rw [quarterMap_square_function, quarterMap_fixed b t hx hz] at h
  have hd : fderiv ℝ (fun x => scaledFlow (4*t) x - scaledDeck (winding .i)) =
      fderiv ℝ (scaledFlow (4*t)) := funext fun x => fderiv_sub_const _
  simpa only [third, hd] using h

theorem quarter_hit_fixed (b t : ℝ)
    (hx : scaledFlow t (chart .i ![0,b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0,b]) 2 = 1/2) :
    quarterReversor true (scaledFlow t (chart .i ![0,b])) =
      scaledFlow t (chart .i ![0,b]) := by
  ext i
  fin_cases i
  · change -scaledFlow t (chart .i ![0,b]) 0 = scaledFlow t (chart .i ![0,b]) 0
    rw [hx]
    exact neg_zero
  · rfl
  · change 1 - scaledFlow t (chart .i ![0,b]) 2 = scaledFlow t (chart .i ![0,b]) 2
    rw [hz]
    norm_num

def fullA (t : ℝ) (x u : Space) : Space := quarterA t x (quarterA t x u)
def fullH (t : ℝ) (x u v : Space) : Space :=
  quarterH t x (quarterA t x u) (quarterA t x v) + quarterA t x (quarterH t x u v)
def fullK (t : ℝ) (x w u v : Space) : Space :=
  quarterK t x (quarterA t x w) (quarterA t x u) (quarterA t x v) +
  quarterH t x (quarterH t x w u) (quarterA t x v) +
  quarterH t x (quarterA t x u) (quarterH t x w v) +
  quarterH t x (quarterA t x w) (quarterH t x u v) +
  quarterA t x (quarterK t x w u v)

theorem fullA_eq (b t : ℝ)
    (hx : scaledFlow t (chart .i ![0,b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0,b]) 2 = 1/2) (u : Space) :
    fderiv ℝ (scaledFlow (4*t)) (chart .i ![0,b]) u =
      fullA t (chart .i ![0,b]) u := by
  have h := congrArg (fun f : Space → Space => fderiv ℝ f (chart .i ![0,b]) u)
    (quarterMap_square_function t)
  rw [fderiv_comp _ ((quarterMap_contDiff t 1).differentiable (by norm_num) _)
    ((quarterMap_contDiff t 1).differentiable (by norm_num) _),
    ContinuousLinearMap.comp_apply, quarterMap_fixed b t hx hz, fderiv_sub_const] at h
  simpa only [quarterA_eq t _ _ (quarter_hit_fixed b t hx hz), fullA] using h.symm

theorem fullH_eq (b t : ℝ)
    (hx : scaledFlow t (chart .i ![0,b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0,b]) 2 = 1/2) (u v : Space) :
    second (scaledFlow (4*t)) (chart .i ![0,b]) u v =
      fullH t (chart .i ![0,b]) u v := by
  rw [full_second b t hx hz]
  simp only [quarterA_eq t _ _ (quarter_hit_fixed b t hx hz),
    quarterH_eq t _ _ _ (quarter_hit_fixed b t hx hz), fullH]

theorem fullK_eq (b t : ℝ)
    (hx : scaledFlow t (chart .i ![0,b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0,b]) 2 = 1/2) (w u v : Space) :
    third (scaledFlow (4*t)) (chart .i ![0,b]) w u v =
      fullK t (chart .i ![0,b]) w u v := by
  rw [full_third b t hx hz]
  simp only [quarterA_eq t _ _ (quarter_hit_fixed b t hx hz),
    quarterH_eq t _ _ _ (quarter_hit_fixed b t hx hz),
    quarterK_eq t _ _ _ _ (quarter_hit_fixed b t hx hz), fullK]

/-- These are exactly the fixed-time source jets consumed by the event-time
formulas, in the original section chart. No Taylor factorial is inserted. -/
theorem source_first (b t : ℝ)
    (hx : scaledFlow t (chart .i ![0,b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0,b]) 2 = 1/2) (u : Plane) :
    ReturnEventJet.source1 .i (4*t) ![0,b] u =
      fullA t (chart .i ![0,b]) (sectionLinear .i u) := by
  have h := fixedTimeSource_iterated .i (4*t) 1 ![0,b] ![u]
  simpa only [iteratedFDeriv_one_apply, Matrix.cons_val_zero,
    fullA_eq b t hx hz, ReturnEventJet.source1] using h

theorem source_second (b t : ℝ)
    (hx : scaledFlow t (chart .i ![0,b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0,b]) 2 = 1/2) (u v : Plane) :
    ReturnEventJet.source2 .i (4*t) ![0,b] u v =
      fullH t (chart .i ![0,b]) (sectionLinear .i u) (sectionLinear .i v) := by
  unfold ReturnEventJet.source2
  rw [fixedTimeSource_iterated]
  have hd : (fun j : Fin 2 => sectionLinear .i (![u,v] j)) =
      ![sectionLinear .i u, sectionLinear .i v] := by
    funext j
    fin_cases j <;> rfl
  rw [hd, ← second_eq_iterated, fullH_eq b t hx hz]

theorem source_third (b t : ℝ)
    (hx : scaledFlow t (chart .i ![0,b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0,b]) 2 = 1/2) (w u v : Plane) :
    ReturnEventJet.source3 .i (4*t) ![0,b] w u v =
      fullK t (chart .i ![0,b]) (sectionLinear .i w) (sectionLinear .i u)
        (sectionLinear .i v) := by
  unfold ReturnEventJet.source3
  rw [fixedTimeSource_iterated]
  have hd : (fun j : Fin 3 => sectionLinear .i (![w,u,v] j)) =
      ![sectionLinear .i w, sectionLinear .i u, sectionLinear .i v] := by
    funext j
    fin_cases j <;> rfl
  rw [hd, ← third_eq_iterated, fullK_eq b t hx hz]

end ABCFlow.KAM.CoreIQuarterHigher

