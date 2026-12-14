/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-2955001 : ℚ) / 1152921504606846976, (2955007 : ℚ) / 1152921504606846976⟩, ⟨(-2803705 : ℚ) / 1152921504606846976, (2803719 : ℚ) / 1152921504606846976⟩, ⟨(-949655 : ℚ) / 1152921504606846976, (474827 : ℚ) / 576460752303423488⟩], ![⟨(-36493001 : ℚ) / 1152921504606846976, (36493005 : ℚ) / 1152921504606846976⟩, ⟨(-34351301 : ℚ) / 1152921504606846976, (4293913 : ℚ) / 144115188075855872⟩, ⟨(-6629823 : ℚ) / 576460752303423488, (6629823 : ℚ) / 576460752303423488⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state21, box21⟩

end ABCFlow.Leg6Tangent.Q3
