/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-1689117778747 : ℚ) / 1152921504606846976, (211139722307 : ℚ) / 144115188075855872⟩, ⟨(-3500438465 : ℚ) / 4503599627370496, (896112247041 : ℚ) / 1152921504606846976⟩, ⟨(-322646565991 : ℚ) / 1152921504606846976, (322646566001 : ℚ) / 1152921504606846976⟩], ![⟨(-2980338296361 : ℚ) / 288230376151711744, (5960676592817 : ℚ) / 576460752303423488⟩, ⟨(-3089547088377 : ℚ) / 576460752303423488, (6179094176769 : ℚ) / 1152921504606846976⟩, ⟨(-2188006946355 : ℚ) / 1152921504606846976, (2188006946381 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state119, box119⟩

end ABCFlow.Leg2Tangent.Q0
