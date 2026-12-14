/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-325897369 : ℚ) / 36028797018963968, (2607178675 : ℚ) / 288230376151711744⟩, ⟨(-9942268633 : ℚ) / 1152921504606846976, (9942268629 : ℚ) / 1152921504606846976⟩, ⟨(-4344727099 : ℚ) / 576460752303423488, (8689454199 : ℚ) / 1152921504606846976⟩], ![⟨(-201527338729 : ℚ) / 1152921504606846976, (201527337939 : ℚ) / 1152921504606846976⟩, ⟨(-87198123029 : ℚ) / 1152921504606846976, (87198123025 : ℚ) / 1152921504606846976⟩, ⟨(-75816938249 : ℚ) / 1152921504606846976, (75816938251 : ℚ) / 1152921504606846976⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state65, box65⟩

end ABCFlow.Leg2Tangent.Q1
