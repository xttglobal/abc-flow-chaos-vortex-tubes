/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RationalInterval

/-! Small runtime metadata, independent of the large accepted event traces.
Equality to the installed actual events is proved separately, in
`ActualAdmissibleIntegration.lean`. -/

set_option autoImplicit false
namespace ABCFlow.FastConeStep

structure WindowData where
  left : ℚ
  right : ℚ
  winding : ℤ

def recordedWindow : Fin 9 → WindowData
  | 0 => ⟨31651623 / 2000000, 15831648573 / 1000000000, 1⟩
  | 1 => ⟨31651623 / 2000000, 15831648573 / 1000000000, 1⟩
  | 2 => ⟨15827158369 / 1000000000, 7916459221 / 500000000, 1⟩
  | 3 => ⟨3168944839 / 200000000, 3962606493 / 250000000, 1⟩
  | 4 => ⟨641317429 / 40000000, 16038707361 / 1000000000, 1⟩
  | 5 => ⟨4245877671 / 500000000, 8497021593 / 1000000000, 1⟩
  | 6 => ⟨23514325347 / 1000000000, 5880212313 / 250000000, 1⟩
  | 7 => ⟨1996498293 / 125000000, 7989230003 / 500000000, 1⟩
  | 8 => ⟨15839183987 / 1000000000, 15845149399 / 1000000000, 1⟩

end ABCFlow.FastConeStep
