/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-3418763 : ℚ) / 576460752303423488, (3418777 : ℚ) / 576460752303423488⟩, ⟨(-2013273 : ℚ) / 576460752303423488, (62915 : ℚ) / 18014398509481984⟩, ⟨(-1154551 : ℚ) / 1152921504606846976, (1154551 : ℚ) / 1152921504606846976⟩], ![⟨(-1383335333 : ℚ) / 1152921504606846976, (1383335333 : ℚ) / 1152921504606846976⟩, ⟨(-23218641 : ℚ) / 36028797018963968, (742996509 : ℚ) / 1152921504606846976⟩, ⟨(-75325419 : ℚ) / 576460752303423488, (150650837 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state32, box32⟩

end ABCFlow.Leg2Tangent.Q2
