/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-476022383 : ℚ) / 576460752303423488, (952044723 : ℚ) / 1152921504606846976⟩, ⟨(-17557453 : ℚ) / 288230376151711744, (70229813 : ℚ) / 1152921504606846976⟩, ⟨(-45563599 : ℚ) / 576460752303423488, (45563595 : ℚ) / 576460752303423488⟩], ![⟨(-28830642935 : ℚ) / 1152921504606846976, (14415321441 : ℚ) / 576460752303423488⟩, ⟨(-2101755733 : ℚ) / 1152921504606846976, (2101755729 : ℚ) / 1152921504606846976⟩, ⟨(-2779246463 : ℚ) / 1152921504606846976, (2779246455 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state55, box55⟩

end ABCFlow.Leg6Tangent.Q0
