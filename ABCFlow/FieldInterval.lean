/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TrigInterval
import ABCFlow.TimeJets

/-! Rational enclosures of all three components of the actual ABC field. -/

set_option autoImplicit false

namespace ABCFlow.FieldInterval

abbrev Box := Fin 3 → RationalInterval

def enclosure (n : ℕ) (B : Box) (winding : Fin 3 → ℤ) (reflect : Fin 3 → Bool)
    (i : Fin 3) : RationalInterval :=
  (TrigInterval.reducedSin n (B (TimeJets.sinIndex i)) (winding (TimeJets.sinIndex i))
    (reflect (TimeJets.sinIndex i))).add
      (TrigInterval.reducedCos n (B (TimeJets.cosIndex i)) (winding (TimeJets.cosIndex i))
        (reflect (TimeJets.cosIndex i)))

theorem enclosure_mem (n : ℕ) (B : Box) (winding : Fin 3 → ℤ) (reflect : Fin 3 → Bool)
    {x : Space} (hx : ∀ i, x i ∈ B i) (i : Fin 3) :
    field x i ∈ enclosure n B winding reflect i := by
  rw [TimeJets.field_coordinate]
  exact RationalInterval.add_mem
    (TrigInterval.reducedSin_mem n (hx _) _ _)
    (TrigInterval.reducedCos_mem n (hx _) _ _)

end ABCFlow.FieldInterval
