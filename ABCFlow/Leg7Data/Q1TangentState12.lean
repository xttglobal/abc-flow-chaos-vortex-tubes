/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-209851 : ℚ) / 1152921504606846976, (26231 : ℚ) / 144115188075855872⟩, ⟨(-77229 : ℚ) / 576460752303423488, (154453 : ℚ) / 1152921504606846976⟩, ⟨(-103353 : ℚ) / 1152921504606846976, (103351 : ℚ) / 1152921504606846976⟩], ![⟨(-1493481 : ℚ) / 36028797018963968, (47791393 : ℚ) / 1152921504606846976⟩, ⟨(-35273027 : ℚ) / 1152921504606846976, (551141 : ℚ) / 18014398509481984⟩, ⟨(-5914455 : ℚ) / 288230376151711744, (5914455 : ℚ) / 288230376151711744⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state12, box12⟩

end ABCFlow.Leg7Tangent.Q1
