/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-16941998965 : ℚ) / 288230376151711744, (33883997109 : ℚ) / 576460752303423488⟩, ⟨(-53315845271 : ℚ) / 1152921504606846976, (416530041 : ℚ) / 9007199254740992⟩, ⟨(-3690888899 : ℚ) / 72057594037927936, (14763555595 : ℚ) / 288230376151711744⟩], ![⟨(-284384167589 : ℚ) / 576460752303423488, (568768335349 : ℚ) / 1152921504606846976⟩, ⟨(-204513579561 : ℚ) / 576460752303423488, (51128394891 : ℚ) / 144115188075855872⟩, ⟨(-14086153225 : ℚ) / 36028797018963968, (450756903203 : ℚ) / 1152921504606846976⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state77, box77⟩

end ABCFlow.Leg7Tangent.Q1
