/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-63228474077 : ℚ) / 1152921504606846976, (31614237279 : ℚ) / 576460752303423488⟩, ⟨(-30840090019 : ℚ) / 1152921504606846976, (30840090019 : ℚ) / 1152921504606846976⟩, ⟨(-47661594559 : ℚ) / 1152921504606846976, (744712415 : ℚ) / 18014398509481984⟩], ![⟨(-607186063939 : ℚ) / 1152921504606846976, (607186064435 : ℚ) / 1152921504606846976⟩, ⟨(-69206467387 : ℚ) / 288230376151711744, (276825869547 : ℚ) / 1152921504606846976⟩, ⟨(-426430645261 : ℚ) / 1152921504606846976, (106607661315 : ℚ) / 288230376151711744⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state79, box79⟩

end ABCFlow.Leg3Tangent.Q1
