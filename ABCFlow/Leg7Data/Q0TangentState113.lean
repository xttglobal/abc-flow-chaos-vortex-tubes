/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-17090516345 : ℚ) / 36028797018963968, (546896521579 : ℚ) / 1152921504606846976⟩, ⟨(-664657214989 : ℚ) / 1152921504606846976, (332328607489 : ℚ) / 576460752303423488⟩, ⟨(-584036960293 : ℚ) / 1152921504606846976, (146009240067 : ℚ) / 288230376151711744⟩], ![⟨(-3839333226375 : ℚ) / 1152921504606846976, (1919666613231 : ℚ) / 576460752303423488⟩, ⟨(-4243678215029 : ℚ) / 1152921504606846976, (2121839107511 : ℚ) / 576460752303423488⟩, ⟨(-3605824895991 : ℚ) / 1152921504606846976, (112682028001 : ℚ) / 36028797018963968⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state113, box113⟩

end ABCFlow.Leg7Tangent.Q0
