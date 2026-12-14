/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-2954323 : ℚ) / 1152921504606846976, (1477161 : ℚ) / 576460752303423488⟩, ⟨(-1401973 : ℚ) / 576460752303423488, (2803941 : ℚ) / 1152921504606846976⟩, ⟨(-949537 : ℚ) / 1152921504606846976, (949537 : ℚ) / 1152921504606846976⟩], ![⟨(-18242567 : ℚ) / 576460752303423488, (36485139 : ℚ) / 1152921504606846976⟩, ⟨(-34354123 : ℚ) / 1152921504606846976, (34354117 : ℚ) / 1152921504606846976⟩, ⟨(-6629109 : ℚ) / 576460752303423488, (6629109 : ℚ) / 576460752303423488⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state21, box21⟩

end ABCFlow.Leg6Tangent.Q2
