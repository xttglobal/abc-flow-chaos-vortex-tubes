/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-605561 : ℚ) / 1152921504606846976, (605561 : ℚ) / 1152921504606846976⟩, ⟨(-239015 : ℚ) / 576460752303423488, (478025 : ℚ) / 1152921504606846976⟩, ⟨(-57565 : ℚ) / 576460752303423488, (57565 : ℚ) / 576460752303423488⟩], ![⟨(-68433721 : ℚ) / 576460752303423488, (68433723 : ℚ) / 576460752303423488⟩, ⟨(-27018737 : ℚ) / 288230376151711744, (54037477 : ℚ) / 576460752303423488⟩, ⟨(-25420891 : ℚ) / 1152921504606846976, (25420893 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state19, box19⟩

end ABCFlow.Leg7Tangent.Q3
