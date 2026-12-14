/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-146743 : ℚ) / 144115188075855872, (1173931 : ℚ) / 1152921504606846976⟩, ⟨(-946485 : ℚ) / 1152921504606846976, (29577 : ℚ) / 36028797018963968⟩, ⟨(-186421 : ℚ) / 1152921504606846976, (46605 : ℚ) / 288230376151711744⟩], ![⟨(-260170365 : ℚ) / 1152921504606846976, (260170365 : ℚ) / 1152921504606846976⟩, ⟨(-209865499 : ℚ) / 1152921504606846976, (104932749 : ℚ) / 576460752303423488⟩, ⟨(-38946107 : ℚ) / 1152921504606846976, (38946105 : ℚ) / 1152921504606846976⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state23, box23⟩

end ABCFlow.Leg7Tangent.Q1
