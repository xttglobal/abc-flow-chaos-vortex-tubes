/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-184997 : ℚ) / 288230376151711744, (739987 : ℚ) / 1152921504606846976⟩, ⟨(-599455 : ℚ) / 1152921504606846976, (299725 : ℚ) / 576460752303423488⟩, ⟨(-4097 : ℚ) / 36028797018963968, (131103 : ℚ) / 1152921504606846976⟩], ![⟨(-160615077 : ℚ) / 1152921504606846976, (160615089 : ℚ) / 1152921504606846976⟩, ⟨(-130203129 : ℚ) / 1152921504606846976, (65101559 : ℚ) / 576460752303423488⟩, ⟨(-3418457 : ℚ) / 144115188075855872, (27347659 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state20, box20⟩

end ABCFlow.Leg8Tangent.Q2
