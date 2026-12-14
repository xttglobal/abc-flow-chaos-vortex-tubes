/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-618603441 : ℚ) / 288230376151711744, (309301713 : ℚ) / 144115188075855872⟩, ⟨(-1050736525 : ℚ) / 1152921504606846976, (262684133 : ℚ) / 288230376151711744⟩, ⟨(-472937031 : ℚ) / 576460752303423488, (945874047 : ℚ) / 1152921504606846976⟩], ![⟨(-57902801809 : ℚ) / 1152921504606846976, (14475700435 : ℚ) / 288230376151711744⟩, ⟨(-16754767073 : ℚ) / 1152921504606846976, (4188691767 : ℚ) / 288230376151711744⟩, ⟨(-15103398421 : ℚ) / 1152921504606846976, (15103398421 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state76, box76⟩

end ABCFlow.Leg6Tangent.Q0
