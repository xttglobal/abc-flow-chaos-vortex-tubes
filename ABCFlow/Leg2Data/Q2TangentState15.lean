/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-332393 : ℚ) / 1152921504606846976, (166197 : ℚ) / 576460752303423488⟩, ⟨(-29107 : ℚ) / 144115188075855872, (116431 : ℚ) / 576460752303423488⟩, ⟨(-24883 : ℚ) / 288230376151711744, (99531 : ℚ) / 1152921504606846976⟩], ![⟨(-83908007 : ℚ) / 1152921504606846976, (83908009 : ℚ) / 1152921504606846976⟩, ⟨(-58903687 : ℚ) / 1152921504606846976, (58903685 : ℚ) / 1152921504606846976⟩, ⟨(-25187559 : ℚ) / 1152921504606846976, (25187559 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state15, box15⟩

end ABCFlow.Leg2Tangent.Q2
