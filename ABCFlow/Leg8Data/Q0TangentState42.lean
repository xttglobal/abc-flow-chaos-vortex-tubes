/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-79889473 : ℚ) / 1152921504606846976, (39944711 : ℚ) / 576460752303423488⟩, ⟨(-19228985 : ℚ) / 1152921504606846976, (4807245 : ℚ) / 288230376151711744⟩, ⟨(-6058021 : ℚ) / 576460752303423488, (12116043 : ℚ) / 1152921504606846976⟩], ![⟨(-9279272027 : ℚ) / 1152921504606846976, (9279272313 : ℚ) / 1152921504606846976⟩, ⟨(-1270428601 : ℚ) / 1152921504606846976, (1270428623 : ℚ) / 1152921504606846976⟩, ⟨(-469921381 : ℚ) / 1152921504606846976, (469921381 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state42, box42⟩

end ABCFlow.Leg8Tangent.Q0
