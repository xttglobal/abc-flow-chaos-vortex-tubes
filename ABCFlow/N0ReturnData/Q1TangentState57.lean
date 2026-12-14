/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-2580886197 : ℚ) / 1152921504606846976, (80652717 : ℚ) / 36028797018963968⟩, ⟨(-1118396123 : ℚ) / 1152921504606846976, (1118396131 : ℚ) / 1152921504606846976⟩, ⟨(-469697411 : ℚ) / 576460752303423488, (234848705 : ℚ) / 288230376151711744⟩], ![⟨(-28206998159 : ℚ) / 288230376151711744, (56413996809 : ℚ) / 576460752303423488⟩, ⟨(-5858699243 : ℚ) / 576460752303423488, (5858699245 : ℚ) / 576460752303423488⟩, ⟨(-4698258245 : ℚ) / 576460752303423488, (4698258245 : ℚ) / 576460752303423488⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state57, box57⟩

end ABCFlow.N0ReturnTangent.Q1
