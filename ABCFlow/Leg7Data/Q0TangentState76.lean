/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-55259721347 : ℚ) / 1152921504606846976, (13814930081 : ℚ) / 288230376151711744⟩, ⟨(-52764465297 : ℚ) / 1152921504606846976, (26382232637 : ℚ) / 576460752303423488⟩, ⟨(-25264843587 : ℚ) / 576460752303423488, (50529687171 : ℚ) / 1152921504606846976⟩], ![⟨(-59300358943 : ℚ) / 144115188075855872, (474402871591 : ℚ) / 1152921504606846976⟩, ⟨(-50568025329 : ℚ) / 144115188075855872, (25284012665 : ℚ) / 72057594037927936⟩, ⟨(-385249025541 : ℚ) / 1152921504606846976, (96312256387 : ℚ) / 288230376151711744⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state76, box76⟩

end ABCFlow.Leg7Tangent.Q0
