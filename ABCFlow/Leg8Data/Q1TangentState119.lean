/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-1102217369465 : ℚ) / 576460752303423488, (275554342375 : ℚ) / 144115188075855872⟩, ⟨(-594021448409 : ℚ) / 576460752303423488, (594021448415 : ℚ) / 576460752303423488⟩, ⟨(-434771324935 : ℚ) / 1152921504606846976, (434771324947 : ℚ) / 1152921504606846976⟩], ![⟨(-3353763916591 : ℚ) / 288230376151711744, (13415055666921 : ℚ) / 1152921504606846976⟩, ⟨(-7067569260485 : ℚ) / 1152921504606846976, (3533784630251 : ℚ) / 576460752303423488⟩, ⟨(-2544362290853 : ℚ) / 1152921504606846976, (2544362290875 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state119, box119⟩

end ABCFlow.Leg8Tangent.Q1
