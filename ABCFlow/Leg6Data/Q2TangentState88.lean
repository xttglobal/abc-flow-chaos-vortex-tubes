/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-5822767081 : ℚ) / 1152921504606846976, (5822767041 : ℚ) / 1152921504606846976⟩, ⟨(-6298660421 : ℚ) / 1152921504606846976, (3149330251 : ℚ) / 576460752303423488⟩, ⟨(-857389517 : ℚ) / 1152921504606846976, (428694751 : ℚ) / 576460752303423488⟩], ![⟨(-54192449455 : ℚ) / 576460752303423488, (108384898915 : ℚ) / 1152921504606846976⟩, ⟨(-50330843559 : ℚ) / 576460752303423488, (100661687159 : ℚ) / 1152921504606846976⟩, ⟨(-13743064625 : ℚ) / 1152921504606846976, (13743064615 : ℚ) / 1152921504606846976⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state88, box88⟩

end ABCFlow.Leg6Tangent.Q2
