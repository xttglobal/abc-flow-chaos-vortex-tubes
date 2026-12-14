/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-201633520131 : ℚ) / 576460752303423488, (403267041273 : ℚ) / 1152921504606846976⟩, ⟨(-185270687765 : ℚ) / 1152921504606846976, (185270687783 : ℚ) / 1152921504606846976⟩, ⟨(-40941699223 : ℚ) / 576460752303423488, (20470849609 : ℚ) / 288230376151711744⟩], ![⟨(-3663524073245 : ℚ) / 1152921504606846976, (3663524070647 : ℚ) / 1152921504606846976⟩, ⟨(-45249551133 : ℚ) / 36028797018963968, (361996409071 : ℚ) / 288230376151711744⟩, ⟨(-603675912257 : ℚ) / 1152921504606846976, (301837956121 : ℚ) / 576460752303423488⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state104, box104⟩

end ABCFlow.Leg3Tangent.Q3
