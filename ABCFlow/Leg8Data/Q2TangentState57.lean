/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-704378351 : ℚ) / 288230376151711744, (1408756135 : ℚ) / 576460752303423488⟩, ⟨(-1226971703 : ℚ) / 1152921504606846976, (1226971695 : ℚ) / 1152921504606846976⟩, ⟨(-1027471509 : ℚ) / 1152921504606846976, (513735753 : ℚ) / 576460752303423488⟩], ![⟨(-7168600107 : ℚ) / 72057594037927936, (114697601347 : ℚ) / 1152921504606846976⟩, ⟨(-12124771043 : ℚ) / 1152921504606846976, (12124771037 : ℚ) / 1152921504606846976⟩, ⟨(-9690860081 : ℚ) / 1152921504606846976, (9690860083 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state57, box57⟩

end ABCFlow.Leg8Tangent.Q2
