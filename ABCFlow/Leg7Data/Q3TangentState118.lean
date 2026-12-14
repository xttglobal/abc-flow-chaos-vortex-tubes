/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-876669955945 : ℚ) / 576460752303423488, (1753339911609 : ℚ) / 1152921504606846976⟩, ⟨(-593906902493 : ℚ) / 576460752303423488, (1187813805001 : ℚ) / 1152921504606846976⟩, ⟨(-17077734655 : ℚ) / 36028797018963968, (136621877241 : ℚ) / 288230376151711744⟩], ![⟨(-11409252201675 : ℚ) / 1152921504606846976, (5704626101277 : ℚ) / 576460752303423488⟩, ⟨(-234259333173 : ℚ) / 36028797018963968, (7496298661587 : ℚ) / 1152921504606846976⟩, ⟨(-1694894228237 : ℚ) / 576460752303423488, (3389788456523 : ℚ) / 1152921504606846976⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state118, box118⟩

end ABCFlow.Leg7Tangent.Q3
