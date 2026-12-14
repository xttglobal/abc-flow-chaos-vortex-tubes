/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-324599423 : ℚ) / 36028797018963968, (10387180959 : ℚ) / 1152921504606846976⟩, ⟨(-2477097329 : ℚ) / 288230376151711744, (9908389311 : ℚ) / 1152921504606846976⟩, ⟨(-8652948187 : ℚ) / 1152921504606846976, (8652948189 : ℚ) / 1152921504606846976⟩], ![⟨(-50193615661 : ℚ) / 288230376151711744, (100387231529 : ℚ) / 576460752303423488⟩, ⟨(-86794632797 : ℚ) / 1152921504606846976, (86794632791 : ℚ) / 1152921504606846976⟩, ⟨(-37702480289 : ℚ) / 576460752303423488, (37702480289 : ℚ) / 576460752303423488⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state65, box65⟩

end ABCFlow.Leg2Tangent.Q0
