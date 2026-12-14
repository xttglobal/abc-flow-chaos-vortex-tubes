/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-46746895985 : ℚ) / 72057594037927936, (747950331489 : ℚ) / 1152921504606846976⟩, ⟨(-14179539925 : ℚ) / 144115188075855872, (56718159699 : ℚ) / 576460752303423488⟩, ⟨(-32786362347 : ℚ) / 576460752303423488, (65572724691 : ℚ) / 1152921504606846976⟩], ![⟨(-5912025946095 : ℚ) / 1152921504606846976, (5912025946357 : ℚ) / 1152921504606846976⟩, ⟨(-858135470685 : ℚ) / 1152921504606846976, (858135470667 : ℚ) / 1152921504606846976⟩, ⟨(-492933998221 : ℚ) / 1152921504606846976, (492933998231 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state93, box93⟩

end ABCFlow.Leg7Tangent.Q0
