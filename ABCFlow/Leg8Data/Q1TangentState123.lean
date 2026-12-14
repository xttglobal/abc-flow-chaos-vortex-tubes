/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-4112222889285 : ℚ) / 1152921504606846976, (4112222889379 : ℚ) / 1152921504606846976⟩, ⟨(-1058758209611 : ℚ) / 1152921504606846976, (529379104811 : ℚ) / 576460752303423488⟩, ⟨(-348457180723 : ℚ) / 1152921504606846976, (43557147591 : ℚ) / 144115188075855872⟩], ![⟨(-3111730621719 : ℚ) / 144115188075855872, (12446922487275 : ℚ) / 576460752303423488⟩, ⟨(-6288193240107 : ℚ) / 1152921504606846976, (6288193240125 : ℚ) / 1152921504606846976⟩, ⟨(-254678108137 : ℚ) / 144115188075855872, (2037424865111 : ℚ) / 1152921504606846976⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state123, box123⟩

end ABCFlow.Leg8Tangent.Q1
