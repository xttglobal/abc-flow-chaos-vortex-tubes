/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-2662911 : ℚ) / 576460752303423488, (5325845 : ℚ) / 1152921504606846976⟩, ⟨(-1730811 : ℚ) / 576460752303423488, (3461635 : ℚ) / 1152921504606846976⟩, ⟨(-460371 : ℚ) / 576460752303423488, (920743 : ℚ) / 1152921504606846976⟩], ![⟨(-1114127251 : ℚ) / 1152921504606846976, (1114127251 : ℚ) / 1152921504606846976⟩, ⟨(-674401365 : ℚ) / 1152921504606846976, (674401363 : ℚ) / 1152921504606846976⟩, ⟨(-131023273 : ℚ) / 1152921504606846976, (131023271 : ℚ) / 1152921504606846976⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state31, box31⟩

end ABCFlow.Leg2Tangent.Q2
