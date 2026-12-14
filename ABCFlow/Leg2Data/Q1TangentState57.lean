/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-2342659177 : ℚ) / 1152921504606846976, (2342658267 : ℚ) / 1152921504606846976⟩, ⟨(-250172373 : ℚ) / 288230376151711744, (1000689489 : ℚ) / 1152921504606846976⟩, ⟨(-209996611 : ℚ) / 288230376151711744, (839986445 : ℚ) / 1152921504606846976⟩], ![⟨(-55983885519 : ℚ) / 576460752303423488, (111967770391 : ℚ) / 1152921504606846976⟩, ⟨(-2825279587 : ℚ) / 288230376151711744, (5650559173 : ℚ) / 576460752303423488⟩, ⟨(-9045059499 : ℚ) / 1152921504606846976, (9045059499 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state57, box57⟩

end ABCFlow.Leg2Tangent.Q1
