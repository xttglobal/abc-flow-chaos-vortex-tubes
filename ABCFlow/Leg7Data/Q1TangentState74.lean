/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-9072317327 : ℚ) / 288230376151711744, (36289267353 : ℚ) / 1152921504606846976⟩, ⟨(-24599040001 : ℚ) / 576460752303423488, (24599039987 : ℚ) / 576460752303423488⟩, ⟨(-9366762793 : ℚ) / 288230376151711744, (1170845349 : ℚ) / 36028797018963968⟩], ![⟨(-337798899783 : ℚ) / 1152921504606846976, (168899449993 : ℚ) / 576460752303423488⟩, ⟨(-378284374305 : ℚ) / 1152921504606846976, (378284374311 : ℚ) / 1152921504606846976⟩, ⟨(-143153681195 : ℚ) / 576460752303423488, (286307362393 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state74, box74⟩

end ABCFlow.Leg7Tangent.Q1
