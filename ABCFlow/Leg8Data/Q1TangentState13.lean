/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-8485 : ℚ) / 36028797018963968, (271521 : ℚ) / 1152921504606846976⟩, ⟨(-192883 : ℚ) / 1152921504606846976, (96441 : ℚ) / 576460752303423488⟩, ⟨(-113857 : ℚ) / 1152921504606846976, (28465 : ℚ) / 288230376151711744⟩], ![⟨(-7483179 : ℚ) / 144115188075855872, (59865429 : ℚ) / 1152921504606846976⟩, ⟨(-42658149 : ℚ) / 1152921504606846976, (42658149 : ℚ) / 1152921504606846976⟩, ⟨(-12624831 : ℚ) / 576460752303423488, (12624831 : ℚ) / 576460752303423488⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state13, box13⟩

end ABCFlow.Leg8Tangent.Q1
