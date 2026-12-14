/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-496267809 : ℚ) / 288230376151711744, (1985071321 : ℚ) / 1152921504606846976⟩, ⟨(-387840623 : ℚ) / 576460752303423488, (775681247 : ℚ) / 1152921504606846976⟩, ⟨(-630547889 : ℚ) / 1152921504606846976, (630547889 : ℚ) / 1152921504606846976⟩], ![⟨(-56814926341 : ℚ) / 576460752303423488, (56814926451 : ℚ) / 576460752303423488⟩, ⟨(-144679943 : ℚ) / 18014398509481984, (4629758175 : ℚ) / 576460752303423488⟩, ⟨(-7089473685 : ℚ) / 1152921504606846976, (1772368421 : ℚ) / 288230376151711744⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state57, box57⟩

end ABCFlow.Leg4Tangent.Q2
