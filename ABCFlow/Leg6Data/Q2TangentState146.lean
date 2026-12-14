/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State146
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box146 : Fin 2 → JetChecker.Box := ![![⟨(-1398301343683 : ℚ) / 1152921504606846976, (1398301348417 : ℚ) / 1152921504606846976⟩, ⟨(-278947276603 : ℚ) / 1152921504606846976, (69736819175 : ℚ) / 288230376151711744⟩, ⟨(-5273416239 : ℚ) / 36028797018963968, (42187329911 : ℚ) / 288230376151711744⟩], ![⟨(-929915288633 : ℚ) / 72057594037927936, (232478822203 : ℚ) / 18014398509481984⟩, ⟨(-1834039195891 : ℚ) / 1152921504606846976, (1834039195951 : ℚ) / 1152921504606846976⟩, ⟨(-132312911225 : ℚ) / 144115188075855872, (1058503289799 : ℚ) / 1152921504606846976⟩]]

def state146 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state146, box146⟩

end ABCFlow.Leg6Tangent.Q2
