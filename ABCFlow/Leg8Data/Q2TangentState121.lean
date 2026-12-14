/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-3102312632533 : ℚ) / 1152921504606846976, (96947269741 : ℚ) / 36028797018963968⟩, ⟨(-584733769589 : ℚ) / 576460752303423488, (292366884793 : ℚ) / 288230376151711744⟩, ⟨(-25280515607 : ℚ) / 72057594037927936, (404488249705 : ℚ) / 1152921504606846976⟩], ![⟨(-9419284048327 : ℚ) / 576460752303423488, (18838568096353 : ℚ) / 1152921504606846976⟩, ⟨(-6962810966247 : ℚ) / 1152921504606846976, (6962810966243 : ℚ) / 1152921504606846976⟩, ⟨(-1185236881157 : ℚ) / 576460752303423488, (2370473762305 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state121, box121⟩

end ABCFlow.Leg8Tangent.Q2
