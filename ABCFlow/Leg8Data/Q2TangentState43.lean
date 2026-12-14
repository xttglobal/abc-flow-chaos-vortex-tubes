/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-99373995 : ℚ) / 1152921504606846976, (99373859 : ℚ) / 1152921504606846976⟩, ⟨(-22626611 : ℚ) / 1152921504606846976, (11313299 : ℚ) / 576460752303423488⟩, ⟨(-15236721 : ℚ) / 1152921504606846976, (15236719 : ℚ) / 1152921504606846976⟩], ![⟨(-5511267277 : ℚ) / 576460752303423488, (5511267255 : ℚ) / 576460752303423488⟩, ⟨(-1317941187 : ℚ) / 1152921504606846976, (658970585 : ℚ) / 576460752303423488⟩, ⟨(-261370487 : ℚ) / 576460752303423488, (32671311 : ℚ) / 72057594037927936⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state43, box43⟩

end ABCFlow.Leg8Tangent.Q2
