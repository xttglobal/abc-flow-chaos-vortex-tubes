/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-8167157671 : ℚ) / 18014398509481984, (130674522789 : ℚ) / 288230376151711744⟩, ⟨(-659914807913 : ℚ) / 1152921504606846976, (329957403953 : ℚ) / 576460752303423488⟩, ⟨(-245113816823 : ℚ) / 576460752303423488, (490227633611 : ℚ) / 1152921504606846976⟩], ![⟨(-3422577549473 : ℚ) / 1152921504606846976, (855644387453 : ℚ) / 288230376151711744⟩, ⟨(-996259867781 : ℚ) / 288230376151711744, (3985039471135 : ℚ) / 1152921504606846976⟩, ⟨(-2882575714445 : ℚ) / 1152921504606846976, (720643928617 : ℚ) / 288230376151711744⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state113, box113⟩

end ABCFlow.Leg8Tangent.Q3
