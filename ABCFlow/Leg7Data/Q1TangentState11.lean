/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-20723 : ℚ) / 144115188075855872, (165781 : ℚ) / 1152921504606846976⟩, ⟨(-65151 : ℚ) / 576460752303423488, (65149 : ℚ) / 576460752303423488⟩, ⟨(-47263 : ℚ) / 576460752303423488, (94525 : ℚ) / 1152921504606846976⟩], ![⟨(-37699025 : ℚ) / 1152921504606846976, (37699025 : ℚ) / 1152921504606846976⟩, ⟨(-29719553 : ℚ) / 1152921504606846976, (14859775 : ℚ) / 576460752303423488⟩, ⟨(-21608427 : ℚ) / 1152921504606846976, (5402107 : ℚ) / 288230376151711744⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state11, box11⟩

end ABCFlow.Leg7Tangent.Q1
