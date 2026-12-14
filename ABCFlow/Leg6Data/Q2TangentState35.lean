/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-58177037 : ℚ) / 1152921504606846976, (7272129 : ℚ) / 144115188075855872⟩, ⟨(-1539537 : ℚ) / 36028797018963968, (24632587 : ℚ) / 576460752303423488⟩, ⟨(-32522123 : ℚ) / 1152921504606846976, (32522119 : ℚ) / 1152921504606846976⟩], ![⟨(-384322639 : ℚ) / 288230376151711744, (24020165 : ℚ) / 18014398509481984⟩, ⟨(-1400496885 : ℚ) / 1152921504606846976, (1400496879 : ℚ) / 1152921504606846976⟩, ⟨(-980657487 : ℚ) / 1152921504606846976, (490328743 : ℚ) / 576460752303423488⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state35, box35⟩

end ABCFlow.Leg6Tangent.Q2
