/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-29205664393 : ℚ) / 1152921504606846976, (29205663801 : ℚ) / 1152921504606846976⟩, ⟨(-39643928027 : ℚ) / 1152921504606846976, (9910982003 : ℚ) / 288230376151711744⟩, ⟨(-30292000521 : ℚ) / 1152921504606846976, (15146000259 : ℚ) / 576460752303423488⟩], ![⟨(-65062604361 : ℚ) / 288230376151711744, (8132825539 : ℚ) / 36028797018963968⟩, ⟨(-289207912365 : ℚ) / 1152921504606846976, (289207912353 : ℚ) / 1152921504606846976⟩, ⟨(-109809756715 : ℚ) / 576460752303423488, (13726219589 : ℚ) / 72057594037927936⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state73, box73⟩

end ABCFlow.Leg8Tangent.Q2
