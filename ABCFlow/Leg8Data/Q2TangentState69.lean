/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-16755619019 : ℚ) / 1152921504606846976, (16755618091 : ℚ) / 1152921504606846976⟩, ⟨(-24295610709 : ℚ) / 1152921504606846976, (12147805349 : ℚ) / 576460752303423488⟩, ⟨(-20845254405 : ℚ) / 1152921504606846976, (20845254401 : ℚ) / 1152921504606846976⟩], ![⟨(-3098028063 : ℚ) / 18014398509481984, (99136897865 : ℚ) / 576460752303423488⟩, ⟨(-178378708671 : ℚ) / 1152921504606846976, (178378708663 : ℚ) / 1152921504606846976⟩, ⟨(-152083030137 : ℚ) / 1152921504606846976, (152083030133 : ℚ) / 1152921504606846976⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state69, box69⟩

end ABCFlow.Leg8Tangent.Q2
