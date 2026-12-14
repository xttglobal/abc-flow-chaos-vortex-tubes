/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-145615 : ℚ) / 144115188075855872, (1164921 : ℚ) / 1152921504606846976⟩, ⟨(-940175 : ℚ) / 1152921504606846976, (940173 : ℚ) / 1152921504606846976⟩, ⟨(-90029 : ℚ) / 576460752303423488, (180057 : ℚ) / 1152921504606846976⟩], ![⟨(-131994661 : ℚ) / 576460752303423488, (65997331 : ℚ) / 288230376151711744⟩, ⟨(-213130809 : ℚ) / 1152921504606846976, (213130809 : ℚ) / 1152921504606846976⟩, ⟨(-37739703 : ℚ) / 1152921504606846976, (37739701 : ℚ) / 1152921504606846976⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state23, box23⟩

end ABCFlow.N0ReturnTangent.Q0
