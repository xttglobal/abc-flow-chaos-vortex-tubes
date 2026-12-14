/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-26803 : ℚ) / 576460752303423488, (53605 : ℚ) / 1152921504606846976⟩, ⟨(-25143 : ℚ) / 576460752303423488, (25143 : ℚ) / 576460752303423488⟩, ⟨(-345 : ℚ) / 9007199254740992, (44161 : ℚ) / 1152921504606846976⟩], ![⟨(-13275949 : ℚ) / 1152921504606846976, (13275947 : ℚ) / 1152921504606846976⟩, ⟨(-12524985 : ℚ) / 1152921504606846976, (1565623 : ℚ) / 144115188075855872⟩, ⟨(-5508715 : ℚ) / 576460752303423488, (5508715 : ℚ) / 576460752303423488⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state7, box7⟩

end ABCFlow.Leg2Tangent.Q1
