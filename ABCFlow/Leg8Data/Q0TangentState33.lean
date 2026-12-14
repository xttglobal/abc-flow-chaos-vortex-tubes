/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-10085573 : ℚ) / 1152921504606846976, (10085563 : ℚ) / 1152921504606846976⟩, ⟨(-2693287 : ℚ) / 576460752303423488, (5386567 : ℚ) / 1152921504606846976⟩, ⟨(-417015 : ℚ) / 288230376151711744, (834031 : ℚ) / 576460752303423488⟩], ![⟨(-1721754819 : ℚ) / 1152921504606846976, (860877443 : ℚ) / 576460752303423488⟩, ⟨(-51232659 : ℚ) / 72057594037927936, (819722567 : ℚ) / 1152921504606846976⟩, ⟨(-174738767 : ℚ) / 1152921504606846976, (174738767 : ℚ) / 1152921504606846976⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state33, box33⟩

end ABCFlow.Leg8Tangent.Q0
