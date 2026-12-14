/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-628411378359 : ℚ) / 1152921504606846976, (314205688093 : ℚ) / 576460752303423488⟩, ⟨(-44438186489 : ℚ) / 576460752303423488, (88876372971 : ℚ) / 1152921504606846976⟩, ⟨(-59782027981 : ℚ) / 1152921504606846976, (29891013993 : ℚ) / 576460752303423488⟩], ![⟨(-5427040605481 : ℚ) / 1152921504606846976, (5427040603965 : ℚ) / 1152921504606846976⟩, ⟨(-684035618493 : ℚ) / 1152921504606846976, (684035618485 : ℚ) / 1152921504606846976⟩, ⟨(-55122210695 : ℚ) / 144115188075855872, (220488842781 : ℚ) / 576460752303423488⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state99, box99⟩

end ABCFlow.Leg2Tangent.Q1
