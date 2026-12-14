/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-187680799 : ℚ) / 576460752303423488, (375361641 : ℚ) / 1152921504606846976⟩, ⟨(-82616887 : ℚ) / 1152921504606846976, (82616883 : ℚ) / 1152921504606846976⟩, ⟨(-70773017 : ℚ) / 1152921504606846976, (70773017 : ℚ) / 1152921504606846976⟩], ![⟨(-30511897837 : ℚ) / 1152921504606846976, (30511898121 : ℚ) / 1152921504606846976⟩, ⟨(-1968984647 : ℚ) / 1152921504606846976, (492246163 : ℚ) / 288230376151711744⟩, ⟨(-1162817013 : ℚ) / 1152921504606846976, (1162817013 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state49, box49⟩

end ABCFlow.Leg8Tangent.Q1
