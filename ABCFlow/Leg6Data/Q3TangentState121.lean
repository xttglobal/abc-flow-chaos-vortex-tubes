/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-751597730613 : ℚ) / 1152921504606846976, (751597728625 : ℚ) / 1152921504606846976⟩, ⟨(-7278299299 : ℚ) / 288230376151711744, (3639149649 : ℚ) / 144115188075855872⟩, ⟨(-3637648417 : ℚ) / 288230376151711744, (14550593667 : ℚ) / 1152921504606846976⟩], ![⟨(-375802239503 : ℚ) / 36028797018963968, (3006417915893 : ℚ) / 288230376151711744⟩, ⟨(-333905864497 : ℚ) / 1152921504606846976, (333905864475 : ℚ) / 1152921504606846976⟩, ⟨(-96498573035 : ℚ) / 1152921504606846976, (48249286517 : ℚ) / 576460752303423488⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state121, box121⟩

end ABCFlow.Leg6Tangent.Q3
