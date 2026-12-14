/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-11763242345 : ℚ) / 1152921504606846976, (5881621233 : ℚ) / 576460752303423488⟩, ⟨(-1390300889 : ℚ) / 144115188075855872, (11122407113 : ℚ) / 1152921504606846976⟩, ⟨(-9735173455 : ℚ) / 1152921504606846976, (608448341 : ℚ) / 72057594037927936⟩], ![⟨(-238315037373 : ℚ) / 1152921504606846976, (119157518843 : ℚ) / 576460752303423488⟩, ⟨(-11962556453 : ℚ) / 144115188075855872, (95700451623 : ℚ) / 1152921504606846976⟩, ⟨(-83406274545 : ℚ) / 1152921504606846976, (5212892159 : ℚ) / 72057594037927936⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state66, box66⟩

end ABCFlow.Leg4Tangent.Q2
