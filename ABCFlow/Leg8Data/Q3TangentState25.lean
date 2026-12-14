/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-1809439 : ℚ) / 1152921504606846976, (1809433 : ℚ) / 1152921504606846976⟩, ⟨(-715297 : ℚ) / 576460752303423488, (1430603 : ℚ) / 1152921504606846976⟩, ⟨(-277325 : ℚ) / 1152921504606846976, (138663 : ℚ) / 576460752303423488⟩], ![⟨(-189016327 : ℚ) / 576460752303423488, (378032653 : ℚ) / 1152921504606846976⟩, ⟨(-74429091 : ℚ) / 288230376151711744, (297716371 : ℚ) / 1152921504606846976⟩, ⟨(-25775077 : ℚ) / 576460752303423488, (51550155 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state25, box25⟩

end ABCFlow.Leg8Tangent.Q3
