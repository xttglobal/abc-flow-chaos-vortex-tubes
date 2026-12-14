/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State177
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box177 : Fin 2 → JetChecker.Box := ![![⟨(-1727981171429 : ℚ) / 576460752303423488, (3455962342023 : ℚ) / 1152921504606846976⟩, ⟨(-2618145117609 : ℚ) / 1152921504606846976, (1309072558799 : ℚ) / 576460752303423488⟩, ⟨(-2662458245983 : ℚ) / 1152921504606846976, (2662458246015 : ℚ) / 1152921504606846976⟩], ![⟨(-21745020374317 : ℚ) / 1152921504606846976, (10872510187065 : ℚ) / 576460752303423488⟩, ⟨(-13262754605195 : ℚ) / 1152921504606846976, (13262754605185 : ℚ) / 1152921504606846976⟩, ⟨(-13126310171361 : ℚ) / 1152921504606846976, (6563155085677 : ℚ) / 576460752303423488⟩]]

def state177 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state177, box177⟩

end ABCFlow.Leg6Tangent.Q3
