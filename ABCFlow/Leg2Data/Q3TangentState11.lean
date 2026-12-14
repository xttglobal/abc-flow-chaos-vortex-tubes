/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-75703 : ℚ) / 576460752303423488, (151405 : ℚ) / 1152921504606846976⟩, ⟨(-119687 : ℚ) / 1152921504606846976, (59845 : ℚ) / 576460752303423488⟩, ⟨(-43151 : ℚ) / 576460752303423488, (86299 : ℚ) / 1152921504606846976⟩], ![⟨(-38108263 : ℚ) / 1152921504606846976, (38108261 : ℚ) / 1152921504606846976⟩, ⟨(-30246551 : ℚ) / 1152921504606846976, (30246547 : ℚ) / 1152921504606846976⟩, ⟨(-21875813 : ℚ) / 1152921504606846976, (2734477 : ℚ) / 144115188075855872⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state11, box11⟩

end ABCFlow.Leg2Tangent.Q3
