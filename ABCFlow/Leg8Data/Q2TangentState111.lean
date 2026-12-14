/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-405260075281 : ℚ) / 1152921504606846976, (12664377327 : ℚ) / 36028797018963968⟩, ⟨(-116053159731 : ℚ) / 288230376151711744, (232106319467 : ℚ) / 576460752303423488⟩, ⟨(-414750742473 : ℚ) / 1152921504606846976, (414750742463 : ℚ) / 1152921504606846976⟩], ![⟨(-21566230083 : ℚ) / 9007199254740992, (2760477450325 : ℚ) / 1152921504606846976⟩, ⟨(-88530248467 : ℚ) / 36028797018963968, (2832967950957 : ℚ) / 1152921504606846976⟩, ⟨(-1217822968653 : ℚ) / 576460752303423488, (152227871081 : ℚ) / 72057594037927936⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state111, box111⟩

end ABCFlow.Leg8Tangent.Q2
