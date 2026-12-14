/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-2338138051 : ℚ) / 1152921504606846976, (1169068991 : ℚ) / 576460752303423488⟩, ⟨(-688910369 : ℚ) / 1152921504606846976, (21528449 : ℚ) / 36028797018963968⟩, ⟨(-731407083 : ℚ) / 1152921504606846976, (731407069 : ℚ) / 1152921504606846976⟩], ![⟨(-30539810943 : ℚ) / 576460752303423488, (15269905469 : ℚ) / 288230376151711744⟩, ⟨(-5521845167 : ℚ) / 576460752303423488, (11043690331 : ℚ) / 1152921504606846976⟩, ⟨(-5878175683 : ℚ) / 576460752303423488, (11756351357 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state73, box73⟩

end ABCFlow.Leg6Tangent.Q2
