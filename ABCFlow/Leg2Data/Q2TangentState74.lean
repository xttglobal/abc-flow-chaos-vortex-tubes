/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-28366980509 : ℚ) / 1152921504606846976, (14183490597 : ℚ) / 576460752303423488⟩, ⟨(-32180333217 : ℚ) / 1152921504606846976, (1005635413 : ℚ) / 36028797018963968⟩, ⟨(-27192733861 : ℚ) / 1152921504606846976, (13596366933 : ℚ) / 576460752303423488⟩], ![⟨(-281799511581 : ℚ) / 1152921504606846976, (70449877887 : ℚ) / 288230376151711744⟩, ⟨(-136085248959 : ℚ) / 576460752303423488, (272170497921 : ℚ) / 1152921504606846976⟩, ⟨(-114290403123 : ℚ) / 576460752303423488, (114290403121 : ℚ) / 576460752303423488⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state74, box74⟩

end ABCFlow.Leg2Tangent.Q2
