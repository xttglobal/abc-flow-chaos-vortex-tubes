/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-419220789 : ℚ) / 576460752303423488, (838442423 : ℚ) / 1152921504606846976⟩, ⟨(-120111621 : ℚ) / 576460752303423488, (240223245 : ℚ) / 1152921504606846976⟩, ⟨(-206393407 : ℚ) / 1152921504606846976, (206393407 : ℚ) / 1152921504606846976⟩], ![⟨(-59255928839 : ℚ) / 1152921504606846976, (59255928799 : ℚ) / 1152921504606846976⟩, ⟨(-3722786673 : ℚ) / 1152921504606846976, (3722786671 : ℚ) / 1152921504606846976⟩, ⟨(-1342774687 : ℚ) / 576460752303423488, (2685549373 : ℚ) / 1152921504606846976⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state53, box53⟩

end ABCFlow.Leg2Tangent.Q2
