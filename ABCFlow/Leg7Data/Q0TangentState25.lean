/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-428651 : ℚ) / 288230376151711744, (428651 : ℚ) / 288230376151711744⟩, ⟨(-85383 : ℚ) / 72057594037927936, (1366103 : ℚ) / 1152921504606846976⟩, ⟨(-135857 : ℚ) / 576460752303423488, (271715 : ℚ) / 1152921504606846976⟩], ![⟨(-373859257 : ℚ) / 1152921504606846976, (373859253 : ℚ) / 1152921504606846976⟩, ⟨(-74290031 : ℚ) / 288230376151711744, (297160131 : ℚ) / 1152921504606846976⟩, ⟨(-54074321 : ℚ) / 1152921504606846976, (54074319 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state25, box25⟩

end ABCFlow.Leg7Tangent.Q0
