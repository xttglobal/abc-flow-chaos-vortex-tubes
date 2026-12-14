/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-6836261 : ℚ) / 1152921504606846976, (6836259 : ℚ) / 1152921504606846976⟩, ⟨(-4029249 : ℚ) / 1152921504606846976, (2014627 : ℚ) / 576460752303423488⟩, ⟨(-1155047 : ℚ) / 1152921504606846976, (1155047 : ℚ) / 1152921504606846976⟩], ![⟨(-1383214775 : ℚ) / 1152921504606846976, (1383214753 : ℚ) / 1152921504606846976⟩, ⟨(-23239417 : ℚ) / 36028797018963968, (743661333 : ℚ) / 1152921504606846976⟩, ⟨(-75398971 : ℚ) / 576460752303423488, (37699485 : ℚ) / 288230376151711744⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state32, box32⟩

end ABCFlow.Leg2Tangent.Q3
