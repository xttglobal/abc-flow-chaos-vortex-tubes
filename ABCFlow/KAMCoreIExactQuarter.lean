/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIAffineInputs

/-! Exact real coordinate interpretation of the retained quarter jets.
The tensors are actual derivatives; this module contains no interval
arithmetic and no numerical assumptions. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.CoreIExactQuarter
open CoreIQuarterTensor hiding cubic
open CoreIQuarterHigher hiding hessian
open LocalJet
open scoped BigOperators

structure Context where
  A : Fin 3 → Space
  B : Fin 3 → Space
  H : Fin 3 → Fin 3 → Space
  K : Fin 3 → Fin 3 → Fin 3 → Space

def linear (A : Fin 3 → Space) (u : Space) : Space :=
  fun i => ∑ a : Fin 3, u a * A a i
def quadratic (H : Fin 3 → Fin 3 → Space) (u v : Space) : Space :=
  fun i => ∑ a : Fin 3, u a * (∑ b : Fin 3, v b * H a b i)
def trilinear (K : Fin 3 → Fin 3 → Fin 3 → Space) (w u v : Space) : Space :=
  fun i => ∑ a : Fin 3, w a * (∑ b : Fin 3, u b * (∑ c : Fin 3, v c * K a b c i))

def actual (t : ℝ) (x : Space) : Context :=
  ⟨fun a => forward t x (axis a), fun a => backward t x (axis a),
    fun a b => CoreIQuarterHigher.hessian t x (axis a) (axis b),
    fun a b c => cubic t x (axis a) (axis b) (axis c)⟩

theorem linear_actual (t : ℝ) (x u : Space) :
    linear (actual t x).A u = forward t x u := by
  ext i
  exact (linear_evaluation _ u i).symm

theorem backward_actual (t : ℝ) (x u : Space) :
    linear (actual t x).B u = backward t x u := by
  ext i
  exact (linear_evaluation _ u i).symm

theorem quadratic_actual (t : ℝ) (x u v : Space) :
    quadratic (actual t x).H u v = CoreIQuarterHigher.hessian t x u v := by
  ext i
  change (∑ a : Fin 3, u a * ∑ b : Fin 3, v b *
    (fderiv ℝ (fderiv ℝ (scaledFlow t)) x (axis a) (axis b)) i) = _
  simp only [Finset.mul_sum]
  exact (second_evaluation _ u v i).symm

theorem trilinear_actual (t : ℝ) (x w u v : Space) :
    trilinear (actual t x).K w u v = cubic t x w u v := by
  ext i
  simp only [trilinear,actual, cubic, third, Finset.mul_sum]
  exact (third_evaluation _ w u v i).symm

theorem hessian_swap (t : ℝ) (x u v : Space) :
    CoreIQuarterHigher.hessian t x u v = CoreIQuarterHigher.hessian t x v u := by
  exact ((scaledFlow_contDiff_spatial t 2).contDiffAt.isSymmSndFDerivAt
    (by norm_num)).eq u v

theorem cubic_swap_first (t : ℝ) (x w u v : Space) :
    cubic t x w u v = cubic t x u w v := by
  have hf : ContDiffAt ℝ 3 (scaledFlow t) x := (scaledFlow_contDiff_spatial t 3).contDiffAt
  have h := ((hf.fderiv_right (m := 2) (by norm_num)).isSymmSndFDerivAt (by norm_num)).eq w u
  exact congrArg (fun L : Space →L[ℝ] Space => L v) h

theorem cubic_swap_last (t : ℝ) (x w u v : Space) :
    cubic t x w u v = cubic t x w v u := by
  have he : (fun y => CoreIQuarterHigher.hessian t y u v) =
      (fun y => CoreIQuarterHigher.hessian t y v u) :=
    funext fun y => hessian_swap t y u v
  rw [cubic, ← second_fderiv (scaledFlow_contDiff_spatial t 3).contDiffAt]
  change fderiv ℝ (fun y => CoreIQuarterHigher.hessian t y u v) x w = _
  rw [he]
  exact second_fderiv (scaledFlow_contDiff_spatial t 3).contDiffAt w v u

def fwd (C : Context) := linear C.A
def bwd (C : Context) := linear C.B
def hess (C : Context) := quadratic C.H
def cub (C : Context) := trilinear C.K
def invH (C : Context) (u v : Space) : Space :=
  -bwd C (hess C (bwd C u) (bwd C v))
def invK (C : Context) (w u v : Space) : Space :=
  -bwd C (cub C (bwd C w) (bwd C u) (bwd C v) +
    hess C (invH C w u) (bwd C v) +
    hess C (bwd C u) (invH C w v) +
    hess C (bwd C w) (invH C u v))
def qa (C : Context) (u : Space) : Space :=
  quarterReversorLinear false (bwd C (quarterReversorLinear true (fwd C u)))
def qh (C : Context) (u v : Space) : Space :=
  quarterReversorLinear false
    (invH C (quarterReversorLinear true (fwd C u)) (quarterReversorLinear true (fwd C v)) +
      bwd C (quarterReversorLinear true (hess C u v)))
def qk (C : Context) (w u v : Space) : Space :=
  quarterReversorLinear false
    (invK C (quarterReversorLinear true (fwd C w))
      (quarterReversorLinear true (fwd C u)) (quarterReversorLinear true (fwd C v)) +
      invH C (quarterReversorLinear true (hess C w u)) (quarterReversorLinear true (fwd C v)) +
      invH C (quarterReversorLinear true (fwd C u)) (quarterReversorLinear true (hess C w v)) +
      invH C (quarterReversorLinear true (fwd C w)) (quarterReversorLinear true (hess C u v)) +
      bwd C (quarterReversorLinear true (cub C w u v)))
def fa (C : Context) (u : Space) : Space := qa C (qa C u)
def fh (C : Context) (u v : Space) : Space :=
  qh C (qa C u) (qa C v) + qa C (qh C u v)
def fk (C : Context) (w u v : Space) : Space :=
  qk C (qa C w) (qa C u) (qa C v) +
  qh C (qh C w u) (qa C v) + qh C (qa C u) (qh C w v) +
  qh C (qa C w) (qh C u v) + qa C (qk C w u v)

theorem exact_reconstruction (t : ℝ) (x w u v : Space) :
    fa (actual t x) u = fullA t x u ∧
    fh (actual t x) u v = fullH t x u v ∧
    fk (actual t x) w u v = fullK t x w u v := by
  simp only [fa,fh,fk,qa,qh,qk,invH,invK,fwd,bwd,hess,cub,
    linear_actual,backward_actual,quadratic_actual,trilinear_actual,
    fullA,fullH,fullK,quarterA,quarterH,quarterK,inverseH,inverseK]
  exact ⟨trivial,trivial,trivial⟩

end ABCFlow.KAM.CoreIExactQuarter
