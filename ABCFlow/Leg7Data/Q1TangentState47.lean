/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-59309837 : ℚ) / 288230376151711744, (118619317 : ℚ) / 576460752303423488⟩, ⟨(-49989553 : ℚ) / 1152921504606846976, (49989527 : ℚ) / 1152921504606846976⟩, ⟨(-310233 : ℚ) / 9007199254740992, (39709823 : ℚ) / 1152921504606846976⟩], ![⟨(-11409174035 : ℚ) / 576460752303423488, (1426146759 : ℚ) / 72057594037927936⟩, ⟨(-241124431 : ℚ) / 144115188075855872, (964497725 : ℚ) / 576460752303423488⟩, ⟨(-483743233 : ℚ) / 576460752303423488, (967486467 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state47, box47⟩

end ABCFlow.Leg7Tangent.Q1
