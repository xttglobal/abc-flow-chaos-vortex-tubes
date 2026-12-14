/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-21313845915 : ℚ) / 576460752303423488, (10656923113 : ℚ) / 288230376151711744⟩, ⟨(-32873795835 : ℚ) / 1152921504606846976, (32873795833 : ℚ) / 1152921504606846976⟩, ⟨(-37161704413 : ℚ) / 1152921504606846976, (9290426105 : ℚ) / 288230376151711744⟩], ![⟨(-198967441583 : ℚ) / 576460752303423488, (6217732549 : ℚ) / 18014398509481984⟩, ⟨(-277619165455 : ℚ) / 1152921504606846976, (138809582729 : ℚ) / 576460752303423488⟩, ⟨(-78048707247 : ℚ) / 288230376151711744, (312194828981 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state76, box76⟩

end ABCFlow.Leg2Tangent.Q2
