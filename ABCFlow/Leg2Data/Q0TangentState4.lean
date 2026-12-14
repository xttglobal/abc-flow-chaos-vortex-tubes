/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-30701 : ℚ) / 1152921504606846976, (30703 : ℚ) / 1152921504606846976⟩, ⟨(-25539 : ℚ) / 1152921504606846976, (25537 : ℚ) / 1152921504606846976⟩, ⟨(-24593 : ℚ) / 1152921504606846976, (1537 : ℚ) / 72057594037927936⟩], ![⟨(-7431181 : ℚ) / 1152921504606846976, (7431181 : ℚ) / 1152921504606846976⟩, ⟨(-1552671 : ℚ) / 288230376151711744, (3105343 : ℚ) / 576460752303423488⟩, ⟨(-5984553 : ℚ) / 1152921504606846976, (5984553 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state4, box4⟩

end ABCFlow.Leg2Tangent.Q0
