/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-496803790627 : ℚ) / 1152921504606846976, (62100474311 : ℚ) / 144115188075855872⟩, ⟨(-24197586993 : ℚ) / 1152921504606846976, (6049396799 : ℚ) / 288230376151711744⟩, ⟨(-3744310303 : ℚ) / 1152921504606846976, (3744310303 : ℚ) / 1152921504606846976⟩], ![⟨(-8026405618727 : ℚ) / 1152921504606846976, (8026405618137 : ℚ) / 1152921504606846976⟩, ⟨(-345810347139 : ℚ) / 1152921504606846976, (172905173569 : ℚ) / 576460752303423488⟩, ⟨(-26395105271 : ℚ) / 1152921504606846976, (26395105273 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state117, box117⟩

end ABCFlow.Leg6Tangent.Q0
