/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-1998473939 : ℚ) / 576460752303423488, (3996947835 : ℚ) / 1152921504606846976⟩, ⟨(-1155259131 : ℚ) / 576460752303423488, (1155259141 : ℚ) / 576460752303423488⟩, ⟨(-1493113305 : ℚ) / 1152921504606846976, (23329895 : ℚ) / 18014398509481984⟩], ![⟨(-78704389585 : ℚ) / 1152921504606846976, (39352194793 : ℚ) / 576460752303423488⟩, ⟨(-36854937209 : ℚ) / 1152921504606846976, (18427468607 : ℚ) / 576460752303423488⟩, ⟨(-186218295 : ℚ) / 9007199254740992, (23835941745 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state81, box81⟩

end ABCFlow.Leg6Tangent.Q2
