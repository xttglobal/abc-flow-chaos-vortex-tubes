/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-346228727 : ℚ) / 1152921504606846976, (173114149 : ℚ) / 576460752303423488⟩, ⟨(-74209601 : ℚ) / 1152921504606846976, (74209587 : ℚ) / 1152921504606846976⟩, ⟨(-65562323 : ℚ) / 1152921504606846976, (16390581 : ℚ) / 288230376151711744⟩], ![⟨(-35411745203 : ℚ) / 1152921504606846976, (8852936251 : ℚ) / 288230376151711744⟩, ⟨(-976204759 : ℚ) / 576460752303423488, (1952409515 : ℚ) / 1152921504606846976⟩, ⟨(-603172737 : ℚ) / 576460752303423488, (1206345473 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state50, box50⟩

end ABCFlow.Leg4Tangent.Q0
