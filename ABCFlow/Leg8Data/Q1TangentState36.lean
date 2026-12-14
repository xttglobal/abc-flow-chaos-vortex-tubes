/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-20865635 : ℚ) / 1152921504606846976, (10432821 : ℚ) / 576460752303423488⟩, ⟨(-8194781 : ℚ) / 1152921504606846976, (1024347 : ℚ) / 144115188075855872⟩, ⟨(-3244545 : ℚ) / 1152921504606846976, (3244545 : ℚ) / 1152921504606846976⟩], ![⟨(-1579828475 : ℚ) / 576460752303423488, (3159656985 : ℚ) / 1152921504606846976⟩, ⟨(-501340851 : ℚ) / 576460752303423488, (501340855 : ℚ) / 576460752303423488⟩, ⟨(-252270757 : ℚ) / 1152921504606846976, (252270757 : ℚ) / 1152921504606846976⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state36, box36⟩

end ABCFlow.Leg8Tangent.Q1
