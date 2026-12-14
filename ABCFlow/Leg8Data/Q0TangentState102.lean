/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-335445537143 : ℚ) / 576460752303423488, (670891073299 : ℚ) / 1152921504606846976⟩, ⟨(-206500640747 : ℚ) / 1152921504606846976, (206500640755 : ℚ) / 1152921504606846976⟩, ⟨(-86296093593 : ℚ) / 1152921504606846976, (43148046795 : ℚ) / 576460752303423488⟩], ![⟨(-4920726907825 : ℚ) / 1152921504606846976, (2460363456597 : ℚ) / 576460752303423488⟩, ⟨(-658210050643 : ℚ) / 576460752303423488, (658210050643 : ℚ) / 576460752303423488⟩, ⟨(-129821442307 : ℚ) / 288230376151711744, (259642884615 : ℚ) / 576460752303423488⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state102, box102⟩

end ABCFlow.Leg8Tangent.Q0
