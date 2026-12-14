/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-499819659487 : ℚ) / 1152921504606846976, (499819658141 : ℚ) / 1152921504606846976⟩, ⟨(-24464943987 : ℚ) / 1152921504606846976, (24464943981 : ℚ) / 1152921504606846976⟩, ⟨(-1868413347 : ℚ) / 576460752303423488, (3736826693 : ℚ) / 1152921504606846976⟩], ![⟨(-2018811965175 : ℚ) / 288230376151711744, (8075247860347 : ℚ) / 1152921504606846976⟩, ⟨(-350293714075 : ℚ) / 1152921504606846976, (175146857023 : ℚ) / 576460752303423488⟩, ⟨(-26429278289 : ℚ) / 1152921504606846976, (26429278287 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state117, box117⟩

end ABCFlow.Leg6Tangent.Q3
