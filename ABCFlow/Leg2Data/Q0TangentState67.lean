/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-2908152543 : ℚ) / 288230376151711744, (363519053 : ℚ) / 36028797018963968⟩, ⟨(-13183577265 : ℚ) / 1152921504606846976, (13183577259 : ℚ) / 1152921504606846976⟩, ⟨(-12007129153 : ℚ) / 1152921504606846976, (12007129155 : ℚ) / 1152921504606846976⟩], ![⟨(-95273542463 : ℚ) / 576460752303423488, (190547085269 : ℚ) / 1152921504606846976⟩, ⟨(-28273029873 : ℚ) / 288230376151711744, (113092119485 : ℚ) / 1152921504606846976⟩, ⟨(-102392533331 : ℚ) / 1152921504606846976, (102392533333 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state67, box67⟩

end ABCFlow.Leg2Tangent.Q0
