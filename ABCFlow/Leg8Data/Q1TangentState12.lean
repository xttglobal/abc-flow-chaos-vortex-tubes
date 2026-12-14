/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-219657 : ℚ) / 1152921504606846976, (109829 : ℚ) / 576460752303423488⟩, ⟨(-162897 : ℚ) / 1152921504606846976, (10181 : ℚ) / 72057594037927936⟩, ⟨(-108601 : ℚ) / 1152921504606846976, (27151 : ℚ) / 288230376151711744⟩], ![⟨(-48375727 : ℚ) / 1152921504606846976, (12093931 : ℚ) / 288230376151711744⟩, ⟨(-35998827 : ℚ) / 1152921504606846976, (35998827 : ℚ) / 1152921504606846976⟩, ⟨(-24069991 : ℚ) / 1152921504606846976, (24069991 : ℚ) / 1152921504606846976⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state12, box12⟩

end ABCFlow.Leg8Tangent.Q1
