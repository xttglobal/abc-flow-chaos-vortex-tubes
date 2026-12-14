/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-587997937 : ℚ) / 576460752303423488, (1175994939 : ℚ) / 1152921504606846976⟩, ⟨(-374579173 : ℚ) / 1152921504606846976, (374579161 : ℚ) / 1152921504606846976⟩, ⟨(-320067537 : ℚ) / 1152921504606846976, (160033769 : ℚ) / 576460752303423488⟩], ![⟨(-41121380627 : ℚ) / 576460752303423488, (41121380411 : ℚ) / 576460752303423488⟩, ⟨(-5185794275 : ℚ) / 1152921504606846976, (5185794275 : ℚ) / 1152921504606846976⟩, ⟨(-3945245249 : ℚ) / 1152921504606846976, (1972622623 : ℚ) / 576460752303423488⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state55, box55⟩

end ABCFlow.Leg4Tangent.Q0
