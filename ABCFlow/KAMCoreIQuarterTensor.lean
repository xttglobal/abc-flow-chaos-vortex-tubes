/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIQuarterHigher
import ABCFlow.ScaledFlowJointInterval
import ABCFlow.QuarterMatrixTrace

/-! Finite coordinate evaluation for the actual three-dimensional jets.
All coefficients are derivatives, with no factorial normalization. Symmetry
recovers ordered channels from six quadratic and ten cubic channels. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.CoreIQuarterTensor
open ScaledFlowJointInterval
open scoped BigOperators

def axis (a : Fin 3) : Space := Pi.single a 1

theorem axis_decomposition (u : Space) : u = ∑ a : Fin 3, u a • axis a := by
  ext i
  fin_cases i <;> simp [Fin.sum_univ_three, axis, Pi.single_apply]

theorem linear_evaluation (A : Space →L[ℝ] Space) (u : Space) (i : Fin 3) :
    A u i = ∑ a : Fin 3, u a * A (axis a) i := by
  conv_lhs => rw [axis_decomposition u]
  simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]

theorem second_evaluation (H : Space →L[ℝ] Space →L[ℝ] Space)
    (u v : Space) (i : Fin 3) :
    H u v i = ∑ a : Fin 3, ∑ b : Fin 3, u a * (v b * H (axis a) (axis b) i) := by
  conv_lhs => rw [axis_decomposition u, axis_decomposition v]
  simp only [map_sum, map_smul, Finset.sum_apply, Finset.sum_mul, Finset.mul_sum,
    ContinuousLinearMap.sum_apply, ContinuousLinearMap.smul_apply,
    Pi.smul_apply, smul_eq_mul]
  simp only [Fin.sum_univ_three]
  ring

theorem third_evaluation (K : Space →L[ℝ] Space →L[ℝ] Space →L[ℝ] Space)
    (u v w : Space) (i : Fin 3) :
    K u v w i = ∑ a : Fin 3, ∑ b : Fin 3, ∑ c : Fin 3,
      u a * (v b * (w c * K (axis a) (axis b) (axis c) i)) := by
  conv_lhs => rw [axis_decomposition u, axis_decomposition v, axis_decomposition w]
  simp only [map_sum, map_smul, Finset.sum_apply, Finset.sum_mul, Finset.mul_sum,
    ContinuousLinearMap.sum_apply, ContinuousLinearMap.smul_apply,
    Pi.smul_apply, smul_eq_mul]
  simp only [Fin.sum_univ_three]
  ring

def linear (A : Fin 3 → Box) (U : Box) : Box := fun i =>
  RationalInterval.sum Finset.univ (fun a => (U a).mul (A a i))

def quadratic (H : Fin 3 → Fin 3 → Box) (U V : Box) : Box := fun i =>
  RationalInterval.sum Finset.univ (fun a => (U a).mul
    (RationalInterval.sum Finset.univ (fun b => (V b).mul (H a b i))))

def cubic (K : Fin 3 → Fin 3 → Fin 3 → Box) (U V W : Box) : Box := fun i =>
  RationalInterval.sum Finset.univ (fun a => (U a).mul
    (RationalInterval.sum Finset.univ (fun b => (V b).mul
      (RationalInterval.sum Finset.univ (fun c => (W c).mul (K a b c i))))))

theorem linear_mem {A : Space →L[ℝ] Space} {J : Fin 3 → Box} {U : Box} {u : Space}
    (hJ : ∀ a, Mem (J a) (A (axis a))) (hu : Mem U u) : Mem (linear J U) (A u) := by
  intro i
  rw [linear_evaluation]
  exact RationalInterval.sum_mem _ _ _ (fun a _ => RationalInterval.mul_mem (hu a) (hJ a i))

theorem quadratic_mem {H : Space →L[ℝ] Space →L[ℝ] Space}
    {J : Fin 3 → Fin 3 → Box} {U V : Box} {u v : Space}
    (hJ : ∀ a b, Mem (J a b) (H (axis a) (axis b))) (hu : Mem U u) (hv : Mem V v) :
    Mem (quadratic J U V) (H u v) := by
  intro i
  rw [second_evaluation]
  simp only [← Finset.mul_sum]
  exact RationalInterval.sum_mem _ _ _ (fun a _ => RationalInterval.mul_mem (hu a)
    (RationalInterval.sum_mem _ _ _ (fun b _ => RationalInterval.mul_mem (hv b) (hJ a b i))))

theorem cubic_mem {K : Space →L[ℝ] Space →L[ℝ] Space →L[ℝ] Space}
    {J : Fin 3 → Fin 3 → Fin 3 → Box} {U V W : Box} {u v w : Space}
    (hJ : ∀ a b c, Mem (J a b c) (K (axis a) (axis b) (axis c)))
    (hu : Mem U u) (hv : Mem V v) (hw : Mem W w) : Mem (cubic J U V W) (K u v w) := by
  intro i
  rw [third_evaluation]
  simp only [← Finset.mul_sum]
  exact RationalInterval.sum_mem _ _ _ (fun a _ => RationalInterval.mul_mem (hu a)
    (RationalInterval.sum_mem _ _ _ (fun b _ => RationalInterval.mul_mem (hv b)
      (RationalInterval.sum_mem _ _ _ (fun c _ => RationalInterval.mul_mem (hw c) (hJ a b c i))))))

theorem third_swap_first (t : ℝ) (x u v w : Space) :
    flowThirdDerivative t x u v w = flowThirdDerivative t x v u w := by
  have h := (((flowDerivative_contDiff_spatial t 2).contDiffAt (x := x)).isSymmSndFDerivAt
    (by norm_num)).eq u v
  exact congrArg (fun L : Space →L[ℝ] Space => L w) h

theorem third_swap_last (t : ℝ) (x u v w : Space) :
    flowThirdDerivative t x u v w = flowThirdDerivative t x u w v := by
  have he : (fun y => flowHessian t y v w) = (fun y => flowHessian t y w v) :=
    funext fun y => flowHessian_symmetric t y v w
  rw [← flowHessian_fderiv_apply, he, flowHessian_fderiv_apply]

def symmetricH (H : Fin 3 → Fin 3 → Box) (a b : Fin 3) : Box :=
  if a ≤ b then H a b else H b a

def symmetricK (K : Fin 3 → Fin 3 → Fin 3 → Box) (a b c : Fin 3) : Box :=
  if a ≤ b then
    if b ≤ c then K a b c else if a ≤ c then K a c b else K c a b
  else if a ≤ c then K b a c else if b ≤ c then K b c a else K c b a

theorem symmetricH_mem (t : ℝ) (x : Space) {H : Fin 3 → Fin 3 → Box}
    (hH : ∀ a b, a ≤ b → Mem (H a b) (flowHessian t x (axis a) (axis b))) :
    ∀ a b, Mem (symmetricH H a b) (flowHessian t x (axis a) (axis b)) := by
  intro a b
  unfold symmetricH
  split_ifs with hab
  · exact hH a b hab
  · rw [flowHessian_symmetric]
    exact hH b a (le_of_not_ge hab)

theorem symmetricK_mem (t : ℝ) (x : Space) {K : Fin 3 → Fin 3 → Fin 3 → Box}
    (hK : ∀ a b c, a ≤ b → b ≤ c →
      Mem (K a b c) (flowThirdDerivative t x (axis a) (axis b) (axis c))) :
    ∀ a b c, Mem (symmetricK K a b c) (flowThirdDerivative t x (axis a) (axis b) (axis c)) := by
  intro a b c
  unfold symmetricK
  split_ifs with hab hbc hac hac hbc
  · exact hK a b c hab hbc
  · rw [third_swap_last]
    exact hK a c b hac (le_of_not_ge hbc)
  · rw [third_swap_last, third_swap_first]
    exact hK c a b (le_of_not_ge hac) hab
  · rw [third_swap_first]
    exact hK b a c (le_of_not_ge hab) hac
  · rw [third_swap_first, third_swap_last]
    exact hK b c a hbc (le_of_not_ge hac)
  · rw [third_swap_first, third_swap_last, third_swap_first]
    exact hK c b a (le_of_not_ge hbc) (le_of_not_ge hab)

/-- Determinant one removes division from the backward derivative. -/
theorem backward_matrix (t : ℝ) (x : Space) :
    scaledSpatialMatrix (-t) (scaledFlow t x) = (scaledSpatialMatrix t x).adjugate := by
  have ha : scaledSpatialMatrix t x * (scaledSpatialMatrix t x).adjugate = 1 := by
    rw [Matrix.mul_adjugate, scaledSpatialMatrix_det, one_smul]
  calc
    _ = scaledSpatialMatrix (-t) (scaledFlow t x) * 1 := by simp
    _ = scaledSpatialMatrix (-t) (scaledFlow t x) *
        (scaledSpatialMatrix t x * (scaledSpatialMatrix t x).adjugate) := by rw [ha]
    _ = (scaledSpatialMatrix (-t) (scaledFlow t x) * scaledSpatialMatrix t x) *
        (scaledSpatialMatrix t x).adjugate := by rw [mul_assoc]
    _ = _ := by rw [(scaledSpatialMatrix_inverse t x).1, one_mul]

end ABCFlow.KAM.CoreIQuarterTensor

