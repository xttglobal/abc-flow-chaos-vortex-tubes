/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-304225491 : ℚ) / 576460752303423488, (608450959 : ℚ) / 1152921504606846976⟩, ⟨(-31912133 : ℚ) / 576460752303423488, (31912131 : ℚ) / 576460752303423488⟩, ⟨(-126077941 : ℚ) / 1152921504606846976, (15759741 : ℚ) / 144115188075855872⟩], ![⟨(-18425523043 : ℚ) / 1152921504606846976, (18425523039 : ℚ) / 1152921504606846976⟩, ⟨(-1937996249 : ℚ) / 1152921504606846976, (242249531 : ℚ) / 144115188075855872⟩, ⟨(-3897551883 : ℚ) / 1152921504606846976, (3897551877 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state52, box52⟩

end ABCFlow.Leg6Tangent.Q2
