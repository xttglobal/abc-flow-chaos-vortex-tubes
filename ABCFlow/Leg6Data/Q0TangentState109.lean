/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-70777167843 : ℚ) / 576460752303423488, (141554336785 : ℚ) / 1152921504606846976⟩, ⟨(-32372752073 : ℚ) / 1152921504606846976, (8093188103 : ℚ) / 288230376151711744⟩, ⟨(-414095933 : ℚ) / 1152921504606846976, (103523983 : ℚ) / 288230376151711744⟩], ![⟨(-2306794345221 : ℚ) / 1152921504606846976, (2306794345043 : ℚ) / 1152921504606846976⟩, ⟨(-257293572007 : ℚ) / 576460752303423488, (257293572005 : ℚ) / 576460752303423488⟩, ⟨(-4584872413 : ℚ) / 1152921504606846976, (1146218103 : ℚ) / 288230376151711744⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state109, box109⟩

end ABCFlow.Leg6Tangent.Q0
