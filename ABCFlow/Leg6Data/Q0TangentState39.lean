/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-98252083 : ℚ) / 1152921504606846976, (49126041 : ℚ) / 576460752303423488⟩, ⟨(-35220853 : ℚ) / 576460752303423488, (70441705 : ℚ) / 1152921504606846976⟩, ⟨(-24822347 : ℚ) / 576460752303423488, (49644691 : ℚ) / 1152921504606846976⟩], ![⟨(-2796041299 : ℚ) / 1152921504606846976, (2796041287 : ℚ) / 1152921504606846976⟩, ⟨(-1038424341 : ℚ) / 576460752303423488, (2076848667 : ℚ) / 1152921504606846976⟩, ⟨(-766938363 : ℚ) / 576460752303423488, (1533876721 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state39, box39⟩

end ABCFlow.Leg6Tangent.Q0
