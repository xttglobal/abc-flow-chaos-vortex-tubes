/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-1819541535 : ℚ) / 576460752303423488, (3639081805 : ℚ) / 1152921504606846976⟩, ⟨(-1714618417 : ℚ) / 1152921504606846976, (1714618409 : ℚ) / 1152921504606846976⟩, ⟨(-370785771 : ℚ) / 288230376151711744, (1483143081 : ℚ) / 1152921504606846976⟩], ![⟨(-132372145327 : ℚ) / 1152921504606846976, (132372144919 : ℚ) / 1152921504606846976⟩, ⟨(-16216335395 : ℚ) / 1152921504606846976, (16216335389 : ℚ) / 1152921504606846976⟩, ⟨(-849560563 : ℚ) / 72057594037927936, (6796484505 : ℚ) / 576460752303423488⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state58, box58⟩

end ABCFlow.Leg8Tangent.Q2
