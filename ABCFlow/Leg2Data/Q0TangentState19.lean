/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-276851 : ℚ) / 576460752303423488, (553709 : ℚ) / 1152921504606846976⟩, ⟨(-444087 : ℚ) / 1152921504606846976, (444083 : ℚ) / 1152921504606846976⟩, ⟨(-105735 : ℚ) / 1152921504606846976, (52867 : ℚ) / 576460752303423488⟩], ![⟨(-138232773 : ℚ) / 1152921504606846976, (69116389 : ℚ) / 576460752303423488⟩, ⟨(-27729191 : ℚ) / 288230376151711744, (110916765 : ℚ) / 1152921504606846976⟩, ⟨(-25652829 : ℚ) / 1152921504606846976, (25652829 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state19, box19⟩

end ABCFlow.Leg2Tangent.Q0
