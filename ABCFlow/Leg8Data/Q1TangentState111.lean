/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-403226147859 : ℚ) / 1152921504606846976, (403226147959 : ℚ) / 1152921504606846976⟩, ⟨(-462282366345 : ℚ) / 1152921504606846976, (462282366341 : ℚ) / 1152921504606846976⟩, ⟨(-103178310773 : ℚ) / 288230376151711744, (206356621551 : ℚ) / 576460752303423488⟩], ![⟨(-1371271078991 : ℚ) / 576460752303423488, (685635539661 : ℚ) / 288230376151711744⟩, ⟨(-176020135935 : ℚ) / 72057594037927936, (1408161087469 : ℚ) / 576460752303423488⟩, ⟨(-2419400935359 : ℚ) / 1152921504606846976, (2419400935379 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state111, box111⟩

end ABCFlow.Leg8Tangent.Q1
