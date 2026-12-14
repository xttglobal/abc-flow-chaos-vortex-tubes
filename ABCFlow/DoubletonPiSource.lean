/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Doubleton

/-! Embed a pi-scaled affine family while retaining its exact parameters.
The irrational scale error is enclosed in every coordinate. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.DoubletonPiSource

def sourceBox {m : ℕ} (c : RationalVector) (A : Fin m → RationalVector)
    (P : Fin m → RationalInterval) : JetChecker.Box := fun i =>
  (RationalInterval.point (c i)).add (RationalInterval.sum Finset.univ
    (fun j => (P j).mul (RationalInterval.point (A j i))))

theorem source_mem {m : ℕ} (c : RationalVector) (A : Fin m → RationalVector)
    (P : Fin m → RationalInterval) (ξ : Fin m → ℝ) (hξ : ∀ j, ξ j ∈ P j) (i : Fin 3) :
    (rationalVector c + affineCombination A ξ) i ∈ sourceBox c A P i := by
  have hs := RationalInterval.sum_mem Finset.univ
    (fun j => (P j).mul (RationalInterval.point (A j i)))
    (fun j => ξ j * (A j i : ℝ))
    (fun j _ => RationalInterval.mul_mem (hξ j) (RationalInterval.mem_point _))
  simpa only [sourceBox, rationalVector, affineCombination, Pi.add_apply,
    Finset.sum_apply, Pi.smul_apply, smul_eq_mul] using
    RationalInterval.add_mem (RationalInterval.mem_point (c i)) hs

theorem mem {m : ℕ} (D : Doubleton m) (c : RationalVector) (A : Fin m → RationalVector)
    (piHat : ℚ)
    (hc : D.center = fun i => piHat*c i)
    (hA : D.frame = fun j i => piHat*A j i)
    (hB : D.remainderFrame = fun j i => if j=i then 1 else 0)
    (hR : ∀ i, ((TrigInterval.piBounds.add (RationalInterval.point (-piHat))).mul
      (sourceBox c A D.parameters i)).Included (D.remainderBox i))
    {ξ : Fin m → ℝ} (hξ : ∀ j, ξ j ∈ D.parameters j) :
    D.MemAt ξ (Real.pi • (rationalVector c + affineCombination A ξ)) := by
  let y := rationalVector c + affineCombination A ξ
  let η : Fin 3 → ℝ := fun i => (Real.pi-(piHat : ℝ))*y i
  have hη (i : Fin 3) : η i ∈ D.remainderBox i := by
    apply RationalInterval.mem_of_included (hR i)
    have hp := RationalInterval.add_mem TrigInterval.pi_mem (RationalInterval.mem_point (-piHat))
    simpa only [Rat.cast_neg, ← sub_eq_add_neg] using
      RationalInterval.mul_mem hp (source_mem c A D.parameters ξ hξ i)
  refine ⟨hξ,η,hη,?_⟩
  ext i
  simp only [Doubleton.point, hc, hA, hB, affineCombination, rationalVector,
    Pi.add_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Rat.cast_mul,
    apply_ite, Rat.cast_one, Rat.cast_zero]
  simp only [mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  dsimp [η, y, rationalVector, affineCombination]
  simp only [Pi.add_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  have hs : (∑ j, ξ j * ((piHat : ℝ) * (A j i : ℝ))) =
      (piHat : ℝ) * ∑ j, ξ j * (A j i : ℝ) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [hs]
  simp only [rationalVector]
  ring

end ABCFlow.DoubletonPiSource
