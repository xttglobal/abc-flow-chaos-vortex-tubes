/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-471983 : ℚ) / 576460752303423488, (29499 : ℚ) / 36028797018963968⟩, ⟨(-762359 : ℚ) / 1152921504606846976, (762357 : ℚ) / 1152921504606846976⟩, ⟨(-9139 : ℚ) / 72057594037927936, (146223 : ℚ) / 1152921504606846976⟩], ![⟨(-262197023 : ℚ) / 1152921504606846976, (262197029 : ℚ) / 1152921504606846976⟩, ⟨(-211811763 : ℚ) / 1152921504606846976, (211811761 : ℚ) / 1152921504606846976⟩, ⟨(-18781669 : ℚ) / 576460752303423488, (18781669 : ℚ) / 576460752303423488⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state23, box23⟩

end ABCFlow.Leg4Tangent.Q2
