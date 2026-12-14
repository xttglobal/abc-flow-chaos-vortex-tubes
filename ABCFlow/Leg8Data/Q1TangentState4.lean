/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-35119 : ℚ) / 1152921504606846976, (17559 : ℚ) / 576460752303423488⟩, ⟨(-14623 : ℚ) / 576460752303423488, (29245 : ℚ) / 1152921504606846976⟩, ⟨(-28161 : ℚ) / 1152921504606846976, (55 : ℚ) / 2251799813685248⟩], ![⟨(-7432579 : ℚ) / 1152921504606846976, (3716289 : ℚ) / 576460752303423488⟩, ⟨(-97143 : ℚ) / 18014398509481984, (6217153 : ℚ) / 1152921504606846976⟩, ⟨(-5991051 : ℚ) / 1152921504606846976, (5991053 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state4, box4⟩

end ABCFlow.Leg8Tangent.Q1
