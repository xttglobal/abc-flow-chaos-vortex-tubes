/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-258047 : ℚ) / 9007199254740992, (33029989 : ℚ) / 1152921504606846976⟩, ⟨(-2689101 : ℚ) / 288230376151711744, (10756397 : ℚ) / 1152921504606846976⟩, ⟨(-5018313 : ℚ) / 1152921504606846976, (2509157 : ℚ) / 576460752303423488⟩], ![⟨(-1147232819 : ℚ) / 288230376151711744, (4588931429 : ℚ) / 1152921504606846976⟩, ⟨(-1101238103 : ℚ) / 1152921504606846976, (1101238127 : ℚ) / 1152921504606846976⟩, ⟨(-313226487 : ℚ) / 1152921504606846976, (313226487 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state38, box38⟩

end ABCFlow.Leg8Tangent.Q0
