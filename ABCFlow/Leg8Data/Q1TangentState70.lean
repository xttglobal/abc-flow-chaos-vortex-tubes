/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-18192090361 : ℚ) / 1152921504606846976, (4548022615 : ℚ) / 288230376151711744⟩, ⟨(-28528860987 : ℚ) / 1152921504606846976, (14264430495 : ℚ) / 576460752303423488⟩, ⟨(-23318434113 : ℚ) / 1152921504606846976, (23318434113 : ℚ) / 1152921504606846976⟩], ![⟨(-199382326973 : ℚ) / 1152921504606846976, (199382327641 : ℚ) / 1152921504606846976⟩, ⟨(-52163582345 : ℚ) / 288230376151711744, (104327164691 : ℚ) / 576460752303423488⟩, ⟨(-169448437939 : ℚ) / 1152921504606846976, (169448437945 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state70, box70⟩

end ABCFlow.Leg8Tangent.Q1
