/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-58185 : ℚ) / 144115188075855872, (58185 : ℚ) / 144115188075855872⟩, ⟨(-344605 : ℚ) / 1152921504606846976, (344601 : ℚ) / 1152921504606846976⟩, ⟨(-26573 : ℚ) / 288230376151711744, (106291 : ℚ) / 1152921504606846976⟩], ![⟨(-52937513 : ℚ) / 576460752303423488, (52937515 : ℚ) / 576460752303423488⟩, ⟨(-78439867 : ℚ) / 1152921504606846976, (1225623 : ℚ) / 18014398509481984⟩, ⟨(-24016519 : ℚ) / 1152921504606846976, (24016521 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state17, box17⟩

end ABCFlow.Leg7Tangent.Q3
