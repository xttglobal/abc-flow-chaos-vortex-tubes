/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-152780125 : ℚ) / 1152921504606846976, (152780461 : ℚ) / 1152921504606846976⟩, ⟨(-33747677 : ℚ) / 1152921504606846976, (16873851 : ℚ) / 576460752303423488⟩, ⟨(-12173481 : ℚ) / 576460752303423488, (12173481 : ℚ) / 576460752303423488⟩], ![⟨(-16236719025 : ℚ) / 1152921504606846976, (8118359687 : ℚ) / 576460752303423488⟩, ⟨(-866921199 : ℚ) / 576460752303423488, (1733842419 : ℚ) / 1152921504606846976⟩, ⟨(-760981171 : ℚ) / 1152921504606846976, (760981171 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state45, box45⟩

end ABCFlow.Leg7Tangent.Q2
