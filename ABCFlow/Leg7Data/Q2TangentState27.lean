/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2574991 : ℚ) / 1152921504606846976, (1287503 : ℚ) / 576460752303423488⟩, ⟨(-1986257 : ℚ) / 1152921504606846976, (993139 : ℚ) / 576460752303423488⟩, ⟨(-210913 : ℚ) / 576460752303423488, (421827 : ℚ) / 1152921504606846976⟩], ![⟨(-545396281 : ℚ) / 1152921504606846976, (545396295 : ℚ) / 1152921504606846976⟩, ⟨(-416132119 : ℚ) / 1152921504606846976, (208066069 : ℚ) / 576460752303423488⟩, ⟨(-76554543 : ℚ) / 1152921504606846976, (76554543 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state27, box27⟩

end ABCFlow.Leg7Tangent.Q2
