/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State181
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box181 : Fin 2 → JetChecker.Box := ![![⟨(-8478948332671 : ℚ) / 1152921504606846976, (8478948334867 : ℚ) / 1152921504606846976⟩, ⟨(-1419133689777 : ℚ) / 576460752303423488, (2838267379575 : ℚ) / 1152921504606846976⟩, ⟨(-2037487407647 : ℚ) / 1152921504606846976, (1018743703837 : ℚ) / 576460752303423488⟩], ![⟨(-47302475519975 : ℚ) / 1152921504606846976, (11825618879437 : ℚ) / 288230376151711744⟩, ⟨(-14196634098207 : ℚ) / 1152921504606846976, (14196634098205 : ℚ) / 1152921504606846976⟩, ⟨(-10008148976473 : ℚ) / 1152921504606846976, (5004074488223 : ℚ) / 576460752303423488⟩]]

def state181 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state181, box181⟩

end ABCFlow.Leg6Tangent.Q1
