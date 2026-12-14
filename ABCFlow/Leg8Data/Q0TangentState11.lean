/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-1355 : ℚ) / 9007199254740992, (1355 : ℚ) / 9007199254740992⟩, ⟨(-137047 : ℚ) / 1152921504606846976, (68523 : ℚ) / 576460752303423488⟩, ⟨(-98859 : ℚ) / 1152921504606846976, (49429 : ℚ) / 576460752303423488⟩], ![⟨(-38139703 : ℚ) / 1152921504606846976, (38139705 : ℚ) / 1152921504606846976⟩, ⟨(-1890899 : ℚ) / 72057594037927936, (1890899 : ℚ) / 72057594037927936⟩, ⟨(-21889909 : ℚ) / 1152921504606846976, (10944957 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state11, box11⟩

end ABCFlow.Leg8Tangent.Q0
