/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-3287949143 : ℚ) / 1152921504606846976, (1643974549 : ℚ) / 576460752303423488⟩, ⟨(-811004793 : ℚ) / 576460752303423488, (405502399 : ℚ) / 288230376151711744⟩, ⟨(-1278698597 : ℚ) / 1152921504606846976, (1278698577 : ℚ) / 1152921504606846976⟩], ![⟨(-68161555807 : ℚ) / 1152921504606846976, (68161555807 : ℚ) / 1152921504606846976⟩, ⟨(-25858282611 : ℚ) / 1152921504606846976, (25858282611 : ℚ) / 1152921504606846976⟩, ⟨(-20404291985 : ℚ) / 1152921504606846976, (20404291973 : ℚ) / 1152921504606846976⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state79, box79⟩

end ABCFlow.Leg6Tangent.Q2
