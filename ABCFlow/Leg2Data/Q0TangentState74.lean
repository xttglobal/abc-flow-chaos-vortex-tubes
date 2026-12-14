/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-14088163357 : ℚ) / 576460752303423488, (28176326487 : ℚ) / 1152921504606846976⟩, ⟨(-15929285879 : ℚ) / 576460752303423488, (31858571747 : ℚ) / 1152921504606846976⟩, ⟨(-26982706925 : ℚ) / 1152921504606846976, (1686419183 : ℚ) / 72057594037927936⟩], ![⟨(-279400964551 : ℚ) / 1152921504606846976, (279400964707 : ℚ) / 1152921504606846976⟩, ⟨(-268792848853 : ℚ) / 1152921504606846976, (268792848841 : ℚ) / 1152921504606846976⟩, ⟨(-226253717469 : ℚ) / 1152921504606846976, (56563429369 : ℚ) / 288230376151711744⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state74, box74⟩

end ABCFlow.Leg2Tangent.Q0
