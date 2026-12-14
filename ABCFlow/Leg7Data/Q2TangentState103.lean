/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-212238221331 : ℚ) / 288230376151711744, (848952889983 : ℚ) / 1152921504606846976⟩, ⟨(-130092667737 : ℚ) / 576460752303423488, (260185335473 : ℚ) / 1152921504606846976⟩, ⟨(-55299868775 : ℚ) / 576460752303423488, (110599737551 : ℚ) / 1152921504606846976⟩], ![⟨(-410935095821 : ℚ) / 72057594037927936, (6574961538081 : ℚ) / 1152921504606846976⟩, ⟨(-1758161704197 : ℚ) / 1152921504606846976, (439540426043 : ℚ) / 288230376151711744⟩, ⟨(-176271568581 : ℚ) / 288230376151711744, (705086274335 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state103, box103⟩

end ABCFlow.Leg7Tangent.Q2
