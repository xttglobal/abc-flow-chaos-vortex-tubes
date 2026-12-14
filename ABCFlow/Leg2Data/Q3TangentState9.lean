/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-88691 : ℚ) / 1152921504606846976, (88691 : ℚ) / 1152921504606846976⟩, ⟨(-41135 : ℚ) / 576460752303423488, (41137 : ℚ) / 576460752303423488⟩, ⟨(-60359 : ℚ) / 1152921504606846976, (60357 : ℚ) / 1152921504606846976⟩], ![⟨(-22183559 : ℚ) / 1152921504606846976, (11091779 : ℚ) / 576460752303423488⟩, ⟨(-2584989 : ℚ) / 144115188075855872, (20679909 : ℚ) / 1152921504606846976⟩, ⟨(-3801941 : ℚ) / 288230376151711744, (15207765 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state9, box9⟩

end ABCFlow.Leg2Tangent.Q3
