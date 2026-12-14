/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-482405 : ℚ) / 288230376151711744, (964813 : ℚ) / 576460752303423488⟩, ⟨(-1493527 : ℚ) / 1152921504606846976, (1493515 : ℚ) / 1152921504606846976⟩, ⟨(-148833 : ℚ) / 576460752303423488, (148833 : ℚ) / 576460752303423488⟩], ![⟨(-454321987 : ℚ) / 1152921504606846976, (454321991 : ℚ) / 1152921504606846976⟩, ⟨(-174279501 : ℚ) / 576460752303423488, (348559003 : ℚ) / 1152921504606846976⟩, ⟨(-30053375 : ℚ) / 576460752303423488, (29349 : ℚ) / 562949953421312⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state26, box26⟩

end ABCFlow.Leg2Tangent.Q0
