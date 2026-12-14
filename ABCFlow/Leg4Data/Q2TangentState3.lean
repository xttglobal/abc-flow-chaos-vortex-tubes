/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-9085 : ℚ) / 576460752303423488, (18169 : ℚ) / 1152921504606846976⟩, ⟨(-8223 : ℚ) / 576460752303423488, (4111 : ℚ) / 288230376151711744⟩, ⟨(-14855 : ℚ) / 1152921504606846976, (7427 : ℚ) / 576460752303423488⟩], ![⟨(-2484009 : ℚ) / 576460752303423488, (1242005 : ℚ) / 288230376151711744⟩, ⟨(-4511195 : ℚ) / 1152921504606846976, (4511195 : ℚ) / 1152921504606846976⟩, ⟨(-2038241 : ℚ) / 576460752303423488, (1019121 : ℚ) / 288230376151711744⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state3, box3⟩

end ABCFlow.Leg4Tangent.Q2
