/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-5739461146789 : ℚ) / 1152921504606846976, (2869730573959 : ℚ) / 576460752303423488⟩, ⟨(-92500599917 : ℚ) / 144115188075855872, (740004799321 : ℚ) / 1152921504606846976⟩, ⟨(-201025408961 : ℚ) / 1152921504606846976, (201025408951 : ℚ) / 1152921504606846976⟩], ![⟨(-2326056272921 : ℚ) / 72057594037927936, (18608450183993 : ℚ) / 576460752303423488⟩, ⟨(-4704190248437 : ℚ) / 1152921504606846976, (294011890529 : ℚ) / 72057594037927936⟩, ⟨(-1257334362285 : ℚ) / 1152921504606846976, (1257334362299 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state128, box128⟩

end ABCFlow.N0ReturnTangent.Q1
