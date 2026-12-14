/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-352493269 : ℚ) / 144115188075855872, (1409973247 : ℚ) / 576460752303423488⟩, ⟨(-1227829127 : ℚ) / 1152921504606846976, (1227829135 : ℚ) / 1152921504606846976⟩, ⟨(-1027923259 : ℚ) / 1152921504606846976, (1027923257 : ℚ) / 1152921504606846976⟩], ![⟨(-114811926447 : ℚ) / 1152921504606846976, (114811926985 : ℚ) / 1152921504606846976⟩, ⟨(-379552779 : ℚ) / 36028797018963968, (12145688935 : ℚ) / 1152921504606846976⟩, ⟨(-9704724213 : ℚ) / 1152921504606846976, (9704724213 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state57, box57⟩

end ABCFlow.Leg8Tangent.Q3
