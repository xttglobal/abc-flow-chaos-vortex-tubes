/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-22357105 : ℚ) / 576460752303423488, (698659 : ℚ) / 18014398509481984⟩, ⟨(-12188431 : ℚ) / 1152921504606846976, (12188415 : ℚ) / 1152921504606846976⟩, ⟨(-208371 : ℚ) / 36028797018963968, (6667873 : ℚ) / 1152921504606846976⟩], ![⟨(-1627393659 : ℚ) / 288230376151711744, (3254787331 : ℚ) / 576460752303423488⟩, ⟨(-144661243 : ℚ) / 144115188075855872, (1157289945 : ℚ) / 1152921504606846976⟩, ⟨(-186596343 : ℚ) / 576460752303423488, (186596343 : ℚ) / 576460752303423488⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state40, box40⟩

end ABCFlow.Leg2Tangent.Q0
