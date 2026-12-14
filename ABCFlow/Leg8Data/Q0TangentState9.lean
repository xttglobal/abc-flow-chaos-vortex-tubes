/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-101567 : ℚ) / 1152921504606846976, (101567 : ℚ) / 1152921504606846976⟩, ⟨(-94231 : ℚ) / 1152921504606846976, (47115 : ℚ) / 576460752303423488⟩, ⟨(-8647 : ℚ) / 144115188075855872, (8647 : ℚ) / 144115188075855872⟩], ![⟨(-5549817 : ℚ) / 288230376151711744, (22199269 : ℚ) / 1152921504606846976⟩, ⟨(-10347063 : ℚ) / 576460752303423488, (10347063 : ℚ) / 576460752303423488⟩, ⟨(-7614067 : ℚ) / 576460752303423488, (15228137 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state9, box9⟩

end ABCFlow.Leg8Tangent.Q0
