/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-644600907499 : ℚ) / 1152921504606846976, (644600906831 : ℚ) / 1152921504606846976⟩, ⟨(-187397951697 : ℚ) / 288230376151711744, (374795903395 : ℚ) / 576460752303423488⟩, ⟨(-487045912395 : ℚ) / 1152921504606846976, (7610092381 : ℚ) / 18014398509481984⟩], ![⟨(-4128932378283 : ℚ) / 1152921504606846976, (1032233094509 : ℚ) / 288230376151711744⟩, ⟨(-4500317527953 : ℚ) / 1152921504606846976, (2250158763979 : ℚ) / 576460752303423488⟩, ⟨(-357270249383 : ℚ) / 144115188075855872, (2858161995053 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state114, box114⟩

end ABCFlow.Leg8Tangent.Q2
