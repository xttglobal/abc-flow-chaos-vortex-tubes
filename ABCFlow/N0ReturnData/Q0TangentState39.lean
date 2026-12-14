/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-9665927 : ℚ) / 288230376151711744, (38663705 : ℚ) / 1152921504606846976⟩, ⟨(-11433393 : ℚ) / 1152921504606846976, (11433391 : ℚ) / 1152921504606846976⟩, ⟨(-362539 : ℚ) / 72057594037927936, (5800625 : ℚ) / 1152921504606846976⟩], ![⟨(-5467889883 : ℚ) / 1152921504606846976, (1366972477 : ℚ) / 288230376151711744⟩, ⟨(-1122079433 : ℚ) / 1152921504606846976, (1122079439 : ℚ) / 1152921504606846976⟩, ⟨(-340040241 : ℚ) / 1152921504606846976, (340040241 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state39, box39⟩

end ABCFlow.N0ReturnTangent.Q0
