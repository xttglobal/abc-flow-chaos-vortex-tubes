/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-77251 : ℚ) / 288230376151711744, (309009 : ℚ) / 1152921504606846976⟩, ⟨(-27065 : ℚ) / 144115188075855872, (216517 : ℚ) / 1152921504606846976⟩, ⟨(-46269 : ℚ) / 576460752303423488, (46269 : ℚ) / 576460752303423488⟩], ![⟨(-83799007 : ℚ) / 1152921504606846976, (2618719 : ℚ) / 36028797018963968⟩, ⟨(-29418505 : ℚ) / 576460752303423488, (29418507 : ℚ) / 576460752303423488⟩, ⟨(-6288507 : ℚ) / 288230376151711744, (25154033 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state15, box15⟩

end ABCFlow.Leg3Tangent.Q0
