/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-2134589031 : ℚ) / 1152921504606846976, (1067295069 : ℚ) / 576460752303423488⟩, ⟨(-447477029 : ℚ) / 576460752303423488, (894954057 : ℚ) / 1152921504606846976⟩, ⟨(-46791183 : ℚ) / 72057594037927936, (748658929 : ℚ) / 1152921504606846976⟩], ![⟨(-55754894927 : ℚ) / 576460752303423488, (111509790989 : ℚ) / 1152921504606846976⟩, ⟨(-10809129235 : ℚ) / 1152921504606846976, (5404564619 : ℚ) / 576460752303423488⟩, ⟨(-8603901251 : ℚ) / 1152921504606846976, (8603901249 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state57, box57⟩

end ABCFlow.Leg3Tangent.Q1
