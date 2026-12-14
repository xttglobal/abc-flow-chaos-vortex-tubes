/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-94023734923 : ℚ) / 576460752303423488, (94023734719 : ℚ) / 576460752303423488⟩, ⟨(-64578247131 : ℚ) / 1152921504606846976, (32289123559 : ℚ) / 576460752303423488⟩, ⟨(-52053565987 : ℚ) / 1152921504606846976, (52053565995 : ℚ) / 1152921504606846976⟩], ![⟨(-206718036751 : ℚ) / 144115188075855872, (1653744294291 : ℚ) / 1152921504606846976⟩, ⟨(-67580944299 : ℚ) / 144115188075855872, (540647554371 : ℚ) / 1152921504606846976⟩, ⟨(-217665543939 : ℚ) / 576460752303423488, (435331087893 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state85, box85⟩

end ABCFlow.Leg2Tangent.Q0
