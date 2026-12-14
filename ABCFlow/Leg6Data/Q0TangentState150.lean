/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State150
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box150 : Fin 2 → JetChecker.Box := ![![⟨(-1156539686291 : ℚ) / 576460752303423488, (1156539689245 : ℚ) / 576460752303423488⟩, ⟨(-280354319377 : ℚ) / 1152921504606846976, (140177159727 : ℚ) / 576460752303423488⟩, ⟨(-66299581247 : ℚ) / 576460752303423488, (132599162501 : ℚ) / 1152921504606846976⟩], ![⟨(-12035564176731 : ℚ) / 576460752303423488, (24071128352421 : ℚ) / 1152921504606846976⟩, ⟨(-1804822166119 : ℚ) / 1152921504606846976, (1804822166117 : ℚ) / 1152921504606846976⟩, ⟨(-408702703443 : ℚ) / 576460752303423488, (817405406885 : ℚ) / 1152921504606846976⟩]]

def state150 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state150, box150⟩

end ABCFlow.Leg6Tangent.Q0
