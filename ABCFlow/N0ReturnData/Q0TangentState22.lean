/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-974033 : ℚ) / 1152921504606846976, (974035 : ℚ) / 1152921504606846976⟩, ⟨(-789513 : ℚ) / 1152921504606846976, (789511 : ℚ) / 1152921504606846976⟩, ⟨(-77687 : ℚ) / 576460752303423488, (155373 : ℚ) / 1152921504606846976⟩], ![⟨(-222187637 : ℚ) / 1152921504606846976, (27773455 : ℚ) / 144115188075855872⟩, ⟨(-22535931 : ℚ) / 144115188075855872, (22535931 : ℚ) / 144115188075855872⟩, ⟨(-8281875 : ℚ) / 288230376151711744, (33127499 : ℚ) / 1152921504606846976⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state22, box22⟩

end ABCFlow.N0ReturnTangent.Q0
