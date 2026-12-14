/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Doubleton
import ABCFlow.AffineFrameBounds

/-! Evaluate a projected output together with an affine source observable.
The same source parameters are combined before interval boxing, including
an explicit remainder for the common irrational factor pi. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.DoubletonObservable

def dot (a b : RationalVector) : ℚ := ∑ i, a i*b i

def enclosure (D : Doubleton 2) (a : RationalVector) (piHat c : ℚ)
    (b : Fin 2 → ℚ) (P : Fin 2 → RationalInterval) : RationalInterval :=
  (((RationalInterval.point (dot a D.center + piHat*c)).add
    (RationalInterval.sum Finset.univ (fun j =>
      (RationalInterval.point (dot a (D.frame j)+piHat*b j)).mul (P j)))).add
    (RationalInterval.sum Finset.univ (fun j =>
      (RationalInterval.point (dot a (D.remainderFrame j))).mul (D.remainderBox j)))).add
    ((TrigInterval.piBounds.add (RationalInterval.point (-piHat))).mul
      ((RationalInterval.point c).add (RationalInterval.sum Finset.univ
        (fun j => (RationalInterval.point (b j)).mul (P j)))))

theorem mem (D : Doubleton 2) (a : RationalVector) (piHat c : ℚ)
    (b : Fin 2 → ℚ) (P : Fin 2 → RationalInterval)
    {ξ : Fin 2 → ℝ} {y : Space} (hy : D.MemAt ξ y) (hξ : ∀ j, ξ j ∈ P j) :
    rationalRow a y + Real.pi*((c : ℝ)+∑ j, (b j : ℝ)*ξ j) ∈ enclosure D a piHat c b P := by
  obtain ⟨_,η,hη,rfl⟩ := hy
  have hc := RationalInterval.mem_point (dot a D.center+piHat*c)
  have hl := RationalInterval.sum_mem Finset.univ
    (fun j => (RationalInterval.point (dot a (D.frame j)+piHat*b j)).mul (P j))
    (fun j => ((dot a (D.frame j)+piHat*b j : ℚ) : ℝ)*ξ j)
    (fun j _ => RationalInterval.mul_mem (RationalInterval.mem_point _) (hξ j))
  have hr := RationalInterval.sum_mem Finset.univ
    (fun j => (RationalInterval.point (dot a (D.remainderFrame j))).mul (D.remainderBox j))
    (fun j => (dot a (D.remainderFrame j) : ℝ)*η j)
    (fun j _ => RationalInterval.mul_mem (RationalInterval.mem_point _) (hη j))
  have hb := RationalInterval.sum_mem Finset.univ
    (fun j => (RationalInterval.point (b j)).mul (P j))
    (fun j => (b j : ℝ)*ξ j)
    (fun j _ => RationalInterval.mul_mem (RationalInterval.mem_point _) (hξ j))
  have he := RationalInterval.mul_mem
    (RationalInterval.add_mem TrigInterval.pi_mem (RationalInterval.mem_point (-piHat)))
    (RationalInterval.add_mem (RationalInterval.mem_point c) hb)
  have h := RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.add_mem hc hl) hr) he
  convert! h using 1
  simp [rationalRow_apply,Doubleton.point,affineCombination,rationalVector,dot,
    Fin.sum_univ_two,Fin.sum_univ_three]
  push_cast
  ring

/-- Subtracting a fixed multiple of the event functional is an exact
identity at the same hit. The constant offset can depend on the source. -/
theorem event_tilt_identity (ℓ ψ : Space →L[ℝ] ℝ) (α z d : ℝ) (y : Space)
    (hy : ℓ y = z) : ψ y+d = (ψ-α • ℓ) y+(d+α*z) := by
  simp only [ContinuousLinearMap.sub_apply,ContinuousLinearMap.smul_apply,smul_eq_mul,hy]
  ring

end ABCFlow.DoubletonObservable
