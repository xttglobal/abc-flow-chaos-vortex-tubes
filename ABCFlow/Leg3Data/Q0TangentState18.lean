/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-446863 : ℚ) / 1152921504606846976, (446869 : ℚ) / 1152921504606846976⟩, ⟨(-175111 : ℚ) / 576460752303423488, (175109 : ℚ) / 576460752303423488⟩, ⟨(-46733 : ℚ) / 576460752303423488, (93465 : ℚ) / 1152921504606846976⟩], ![⟨(-120352265 : ℚ) / 1152921504606846976, (30088067 : ℚ) / 288230376151711744⟩, ⟨(-47183169 : ℚ) / 576460752303423488, (94366343 : ℚ) / 1152921504606846976⟩, ⟨(-12363343 : ℚ) / 576460752303423488, (772709 : ℚ) / 36028797018963968⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state18, box18⟩

end ABCFlow.Leg3Tangent.Q0
