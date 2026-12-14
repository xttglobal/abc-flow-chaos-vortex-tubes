/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-1082463 : ℚ) / 1152921504606846976, (1082471 : ℚ) / 1152921504606846976⟩, ⟨(-873627 : ℚ) / 1152921504606846976, (436817 : ℚ) / 576460752303423488⟩, ⟨(-167371 : ℚ) / 1152921504606846976, (167371 : ℚ) / 1152921504606846976⟩], ![⟨(-263694579 : ℚ) / 1152921504606846976, (263694581 : ℚ) / 1152921504606846976⟩, ⟨(-212892697 : ℚ) / 1152921504606846976, (212892695 : ℚ) / 1152921504606846976⟩, ⟨(-4715315 : ℚ) / 144115188075855872, (37722519 : ℚ) / 1152921504606846976⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state23, box23⟩

end ABCFlow.Leg2Tangent.Q2
