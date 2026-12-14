/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-6063076843751 : ℚ) / 1152921504606846976, (6063076843173 : ℚ) / 1152921504606846976⟩, ⟨(-223392906305 : ℚ) / 288230376151711744, (446785812603 : ℚ) / 576460752303423488⟩, ⟨(-256741329511 : ℚ) / 1152921504606846976, (8023166547 : ℚ) / 36028797018963968⟩], ![⟨(-36611862253947 : ℚ) / 1152921504606846976, (1144120695545 : ℚ) / 36028797018963968⟩, ⟨(-5291774075591 : ℚ) / 1152921504606846976, (5291774075603 : ℚ) / 1152921504606846976⟩, ⟨(-1496384564603 : ℚ) / 1152921504606846976, (1496384564607 : ℚ) / 1152921504606846976⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state126, box126⟩

end ABCFlow.Leg8Tangent.Q0
