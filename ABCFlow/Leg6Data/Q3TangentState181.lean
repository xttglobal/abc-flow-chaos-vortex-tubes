/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State181
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box181 : Fin 2 → JetChecker.Box := ![![⟨(-4255240777425 : ℚ) / 576460752303423488, (8510481553865 : ℚ) / 1152921504606846976⟩, ⟨(-2859957332993 : ℚ) / 1152921504606846976, (1429978666487 : ℚ) / 576460752303423488⟩, ⟨(-1027299790609 : ℚ) / 576460752303423488, (2054599581241 : ℚ) / 1152921504606846976⟩], ![⟨(-743943136429 : ℚ) / 18014398509481984, (47612360731239 : ℚ) / 1152921504606846976⟩, ⟨(-14349244910923 : ℚ) / 1152921504606846976, (14349244910917 : ℚ) / 1152921504606846976⟩, ⟨(-10123745175419 : ℚ) / 1152921504606846976, (10123745175411 : ℚ) / 1152921504606846976⟩]]

def state181 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state181, box181⟩

end ABCFlow.Leg6Tangent.Q3
