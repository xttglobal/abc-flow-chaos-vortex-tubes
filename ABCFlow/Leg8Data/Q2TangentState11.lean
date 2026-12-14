/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-86727 : ℚ) / 576460752303423488, (86727 : ℚ) / 576460752303423488⟩, ⟨(-137041 : ℚ) / 1152921504606846976, (8565 : ℚ) / 72057594037927936⟩, ⟨(-98865 : ℚ) / 1152921504606846976, (98865 : ℚ) / 1152921504606846976⟩], ![⟨(-595915 : ℚ) / 18014398509481984, (19069283 : ℚ) / 576460752303423488⟩, ⟨(-30249965 : ℚ) / 1152921504606846976, (30249961 : ℚ) / 1152921504606846976⟩, ⟨(-21888479 : ℚ) / 1152921504606846976, (10944241 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state11, box11⟩

end ABCFlow.Leg8Tangent.Q2
