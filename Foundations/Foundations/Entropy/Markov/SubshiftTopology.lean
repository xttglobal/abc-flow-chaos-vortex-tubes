/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Subshift

/-! Product topology and admissible cylinders.

The admissible path set is closed and the subtype shift is a homeomorphism.
Positive cylinder masses require positive transitions on the allowed edges. -/
noncomputable section
open scoped BigOperators
open MeasureTheory
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]
  [TopologicalSpace I] [DiscreteTopology I]

/-- The admissible path set is closed in the product topology. -/
theorem isClosed_admissible (E : I → I → Prop) : IsClosed (admissible E) := by
  simp only [admissible, Set.setOf_forall]
  apply isClosed_iInter
  intro k
  have hc : Continuous (fun x : ℤ → I => (x k, x (k+1))) := by fun_prop
  exact (isClosed_discrete ({z : I × I | E z.1 z.2})).preimage hc

/-- Shift is a homeomorphism of the actual SFT subtype. -/
def sftShiftHomeomorph (E : I → I → Prop) : SFT E ≃ₜ SFT E where
  toFun := sftShift E
  invFun := sftUnshift E
  left_inv x := by apply Subtype.ext; exact unshift_shift x.val
  right_inv x := by apply Subtype.ext; exact shift_unshift x.val
  continuous_toFun := by
    exact ((shiftHomeomorph (I := I)).continuous.comp continuous_subtype_val).subtype_mk _
  continuous_invFun := by
    exact ((shiftHomeomorph (I := I)).symm.continuous.comp continuous_subtype_val).subtype_mk _

namespace Data
variable (D : Data I)

/-- Positivity of all specified allowed edges gives a positive actual subtype cylinder. -/
theorem subshiftLaw_cyl_pos (E : I → I → Prop)
    (hforbid : ∀ i j, ¬ E i j → D.P i j = 0)
    (hpositive : ∀ i j, E i j → 0 < D.P i j)
    (a : ℤ) (n : ℕ) (w : Fin (n+1) → I)
    (hw : ∀ k : Fin n, E (w k.castSucc) (w k.succ)) :
    0 < D.subshiftLaw E {x | x.val ∈ cyl a n w} := by
  rw [D.subshiftLaw_cyl E hforbid]
  apply ENNReal.ofReal_pos.mpr
  exact mul_pos (D.hpi _) (Finset.prod_pos (fun k _ => hpositive _ _ (hw k)))

end Data
end Foundations.Entropy.Markov
