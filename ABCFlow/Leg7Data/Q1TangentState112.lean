/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-125353850939 : ℚ) / 288230376151711744, (250707700559 : ℚ) / 576460752303423488⟩, ⟨(-280253427519 : ℚ) / 576460752303423488, (280253427521 : ℚ) / 576460752303423488⟩, ⟨(-520023405011 : ℚ) / 1152921504606846976, (8125365703 : ℚ) / 18014398509481984⟩], ![⟨(-3595609296681 : ℚ) / 1152921504606846976, (898902324241 : ℚ) / 288230376151711744⟩, ⟨(-3610671372249 : ℚ) / 1152921504606846976, (3610671372245 : ℚ) / 1152921504606846976⟩, ⟨(-1608788424195 : ℚ) / 576460752303423488, (3217576848405 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state112, box112⟩

end ABCFlow.Leg7Tangent.Q1
