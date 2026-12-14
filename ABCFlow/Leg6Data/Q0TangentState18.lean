/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-1029227 : ℚ) / 1152921504606846976, (514613 : ℚ) / 576460752303423488⟩, ⟨(-1297675 : ℚ) / 1152921504606846976, (648837 : ℚ) / 576460752303423488⟩, ⟨(-363143 : ℚ) / 1152921504606846976, (363143 : ℚ) / 1152921504606846976⟩], ![⟨(-11459701 : ℚ) / 1152921504606846976, (11459695 : ℚ) / 1152921504606846976⟩, ⟨(-7125817 : ℚ) / 576460752303423488, (1781453 : ℚ) / 144115188075855872⟩, ⟨(-4441759 : ℚ) / 1152921504606846976, (4441759 : ℚ) / 1152921504606846976⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state18, box18⟩

end ABCFlow.Leg6Tangent.Q0
