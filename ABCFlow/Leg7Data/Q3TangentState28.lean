/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-1585407 : ℚ) / 576460752303423488, (792703 : ℚ) / 288230376151711744⟩, ⟨(-597667 : ℚ) / 288230376151711744, (2390663 : ℚ) / 1152921504606846976⟩, ⟨(-530793 : ℚ) / 1152921504606846976, (530793 : ℚ) / 1152921504606846976⟩], ![⟨(-658856717 : ℚ) / 1152921504606846976, (658856731 : ℚ) / 1152921504606846976⟩, ⟨(-952493 : ℚ) / 2251799813685248, (121919107 : ℚ) / 288230376151711744⟩, ⟨(-90914401 : ℚ) / 1152921504606846976, (22728601 : ℚ) / 288230376151711744⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state28, box28⟩

end ABCFlow.Leg7Tangent.Q3
