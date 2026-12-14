/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-423751 : ℚ) / 1152921504606846976, (211879 : ℚ) / 576460752303423488⟩, ⟨(-320253 : ℚ) / 1152921504606846976, (320249 : ℚ) / 1152921504606846976⟩, ⟨(-98317 : ℚ) / 1152921504606846976, (24579 : ℚ) / 288230376151711744⟩], ![⟨(-106608495 : ℚ) / 1152921504606846976, (53304249 : ℚ) / 576460752303423488⟩, ⟨(-80633699 : ℚ) / 1152921504606846976, (80633701 : ℚ) / 1152921504606846976⟩, ⟨(-24521381 : ℚ) / 1152921504606846976, (24521381 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state17, box17⟩

end ABCFlow.Leg2Tangent.Q0
