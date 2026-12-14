/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-16829478241 : ℚ) / 1152921504606846976, (8414739261 : ℚ) / 576460752303423488⟩, ⟨(-24385736085 : ℚ) / 1152921504606846976, (6096434023 : ℚ) / 288230376151711744⟩, ⟨(-5233258891 : ℚ) / 288230376151711744, (10466517781 : ℚ) / 576460752303423488⟩], ![⟨(-199197401063 : ℚ) / 1152921504606846976, (199197401503 : ℚ) / 1152921504606846976⟩, ⟨(-179269030699 : ℚ) / 1152921504606846976, (11204314419 : ℚ) / 72057594037927936⟩, ⟨(-9557642395 : ℚ) / 72057594037927936, (38230569581 : ℚ) / 288230376151711744⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state69, box69⟩

end ABCFlow.Leg8Tangent.Q3
