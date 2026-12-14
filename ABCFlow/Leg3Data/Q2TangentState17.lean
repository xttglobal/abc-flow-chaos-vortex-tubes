/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-394017 : ℚ) / 1152921504606846976, (12313 : ℚ) / 36028797018963968⟩, ⟨(-297679 : ℚ) / 1152921504606846976, (297675 : ℚ) / 1152921504606846976⟩, ⟨(-22847 : ℚ) / 288230376151711744, (91387 : ℚ) / 1152921504606846976⟩], ![⟨(-106466311 : ℚ) / 1152921504606846976, (106466317 : ℚ) / 1152921504606846976⟩, ⟨(-40248817 : ℚ) / 576460752303423488, (2515551 : ℚ) / 36028797018963968⟩, ⟨(-24478001 : ℚ) / 1152921504606846976, (12239001 : ℚ) / 576460752303423488⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state17, box17⟩

end ABCFlow.Leg3Tangent.Q2
