/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-53607 : ℚ) / 1152921504606846976, (53611 : ℚ) / 1152921504606846976⟩, ⟨(-50283 : ℚ) / 1152921504606846976, (50281 : ℚ) / 1152921504606846976⟩, ⟨(-44163 : ℚ) / 1152921504606846976, (22081 : ℚ) / 576460752303423488⟩], ![⟨(-13277363 : ℚ) / 1152921504606846976, (13277363 : ℚ) / 1152921504606846976⟩, ⟨(-12524839 : ℚ) / 1152921504606846976, (1565605 : ℚ) / 144115188075855872⟩, ⟨(-11018119 : ℚ) / 1152921504606846976, (11018119 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state7, box7⟩

end ABCFlow.Leg2Tangent.Q0
