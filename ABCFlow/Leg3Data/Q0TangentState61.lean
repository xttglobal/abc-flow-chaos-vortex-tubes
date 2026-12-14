/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-5386948349 : ℚ) / 1152921504606846976, (5386947775 : ℚ) / 1152921504606846976⟩, ⟨(-2806356065 : ℚ) / 1152921504606846976, (2806356059 : ℚ) / 1152921504606846976⟩, ⟨(-1634305951 : ℚ) / 576460752303423488, (51072061 : ℚ) / 18014398509481984⟩], ![⟨(-88895852929 : ℚ) / 576460752303423488, (88895853913 : ℚ) / 576460752303423488⟩, ⟨(-29446000923 : ℚ) / 1152921504606846976, (29446000931 : ℚ) / 1152921504606846976⟩, ⟨(-8421427115 : ℚ) / 288230376151711744, (33685708461 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state61, box61⟩

end ABCFlow.Leg3Tangent.Q0
