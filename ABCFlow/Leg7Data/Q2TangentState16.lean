/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-207323 : ℚ) / 576460752303423488, (207325 : ℚ) / 576460752303423488⟩, ⟨(-293887 : ℚ) / 1152921504606846976, (293893 : ℚ) / 1152921504606846976⟩, ⟨(-106159 : ℚ) / 1152921504606846976, (53081 : ℚ) / 576460752303423488⟩], ![⟨(-47244771 : ℚ) / 576460752303423488, (94489547 : ℚ) / 1152921504606846976⟩, ⟨(-67055013 : ℚ) / 1152921504606846976, (33527509 : ℚ) / 576460752303423488⟩, ⟨(-24168335 : ℚ) / 1152921504606846976, (24168335 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state16, box16⟩

end ABCFlow.Leg7Tangent.Q2
