/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-484285225 : ℚ) / 288230376151711744, (968570365 : ℚ) / 576460752303423488⟩, ⟨(-81764211 : ℚ) / 1152921504606846976, (20441053 : ℚ) / 288230376151711744⟩, ⟨(-42589091 : ℚ) / 576460752303423488, (85178179 : ℚ) / 1152921504606846976⟩], ![⟨(-1817072267 : ℚ) / 36028797018963968, (29073156295 : ℚ) / 576460752303423488⟩, ⟨(-1066677319 : ℚ) / 576460752303423488, (1066677319 : ℚ) / 576460752303423488⟩, ⟨(-1121069925 : ℚ) / 576460752303423488, (560534963 : ℚ) / 288230376151711744⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state60, box60⟩

end ABCFlow.Leg6Tangent.Q3
