/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-50759 : ℚ) / 576460752303423488, (25379 : ℚ) / 288230376151711744⟩, ⟨(-125033 : ℚ) / 1152921504606846976, (15629 : ℚ) / 144115188075855872⟩, ⟨(-51695 : ℚ) / 1152921504606846976, (51695 : ℚ) / 1152921504606846976⟩], ![⟨(-7519 : ℚ) / 9007199254740992, (240609 : ℚ) / 288230376151711744⟩, ⟨(-1185125 : ℚ) / 1152921504606846976, (1185125 : ℚ) / 1152921504606846976⟩, ⟨(-498225 : ℚ) / 1152921504606846976, (498223 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state9, box9⟩

end ABCFlow.Leg6Tangent.Q2
