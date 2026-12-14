/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-178154889 : ℚ) / 1152921504606846976, (178155031 : ℚ) / 1152921504606846976⟩, ⟨(-36755283 : ℚ) / 1152921504606846976, (36755291 : ℚ) / 1152921504606846976⟩, ⟨(-14522353 : ℚ) / 576460752303423488, (29044705 : ℚ) / 1152921504606846976⟩], ![⟨(-18215834543 : ℚ) / 1152921504606846976, (4553958683 : ℚ) / 288230376151711744⟩, ⟨(-738131367 : ℚ) / 576460752303423488, (369065685 : ℚ) / 288230376151711744⟩, ⟨(-359183623 : ℚ) / 576460752303423488, (718367247 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state46, box46⟩

end ABCFlow.N0ReturnTangent.Q1
