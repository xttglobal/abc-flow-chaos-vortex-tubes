/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-187759949 : ℚ) / 576460752303423488, (93879887 : ℚ) / 288230376151711744⟩, ⟨(-82647869 : ℚ) / 1152921504606846976, (41323929 : ℚ) / 576460752303423488⟩, ⟨(-35397415 : ℚ) / 576460752303423488, (17698707 : ℚ) / 288230376151711744⟩], ![⟨(-30526828507 : ℚ) / 1152921504606846976, (30526828395 : ℚ) / 1152921504606846976⟩, ⟨(-1971913069 : ℚ) / 1152921504606846976, (61622283 : ℚ) / 36028797018963968⟩, ⟨(-1164355569 : ℚ) / 1152921504606846976, (1164355569 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state49, box49⟩

end ABCFlow.Leg8Tangent.Q2
