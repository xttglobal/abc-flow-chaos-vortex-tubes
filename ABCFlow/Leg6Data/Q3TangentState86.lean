/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-339952879 : ℚ) / 72057594037927936, (5439245961 : ℚ) / 1152921504606846976⟩, ⟨(-2523783717 : ℚ) / 576460752303423488, (2523783717 : ℚ) / 576460752303423488⟩, ⟨(-1171620793 : ℚ) / 1152921504606846976, (585810397 : ℚ) / 576460752303423488⟩], ![⟨(-101648645479 : ℚ) / 1152921504606846976, (101648645505 : ℚ) / 1152921504606846976⟩, ⟨(-80632763317 : ℚ) / 1152921504606846976, (40316381655 : ℚ) / 576460752303423488⟩, ⟨(-18747643621 : ℚ) / 1152921504606846976, (18747643623 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state86, box86⟩

end ABCFlow.Leg6Tangent.Q3
