/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-18167455 : ℚ) / 1152921504606846976, (9083711 : ℚ) / 576460752303423488⟩, ⟨(-7046651 : ℚ) / 1152921504606846976, (7046637 : ℚ) / 1152921504606846976⟩, ⟨(-2799879 : ℚ) / 1152921504606846976, (2799879 : ℚ) / 1152921504606846976⟩], ![⟨(-3145387181 : ℚ) / 1152921504606846976, (3145387157 : ℚ) / 1152921504606846976⟩, ⟨(-491284107 : ℚ) / 576460752303423488, (982568209 : ℚ) / 1152921504606846976⟩, ⟨(-15423179 : ℚ) / 72057594037927936, (246770865 : ℚ) / 1152921504606846976⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state36, box36⟩

end ABCFlow.Leg2Tangent.Q1
