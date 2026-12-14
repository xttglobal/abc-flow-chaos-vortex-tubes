/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-419043 : ℚ) / 1152921504606846976, (104761 : ℚ) / 288230376151711744⟩, ⟨(-328365 : ℚ) / 1152921504606846976, (328363 : ℚ) / 1152921504606846976⟩, ⟨(-43799 : ℚ) / 576460752303423488, (21899 : ℚ) / 288230376151711744⟩], ![⟨(-119825285 : ℚ) / 1152921504606846976, (119825289 : ℚ) / 1152921504606846976⟩, ⟨(-93928493 : ℚ) / 1152921504606846976, (93928493 : ℚ) / 1152921504606846976⟩, ⟨(-24595189 : ℚ) / 1152921504606846976, (24595189 : ℚ) / 1152921504606846976⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state18, box18⟩

end ABCFlow.Leg4Tangent.Q2
