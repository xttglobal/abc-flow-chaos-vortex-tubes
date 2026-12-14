/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-284753 : ℚ) / 1152921504606846976, (284759 : ℚ) / 1152921504606846976⟩, ⟨(-99269 : ℚ) / 576460752303423488, (198535 : ℚ) / 1152921504606846976⟩, ⟨(-100443 : ℚ) / 1152921504606846976, (100441 : ℚ) / 1152921504606846976⟩], ![⟨(-71909589 : ℚ) / 1152921504606846976, (71909591 : ℚ) / 1152921504606846976⟩, ⟨(-50270117 : ℚ) / 1152921504606846976, (25135059 : ℚ) / 576460752303423488⟩, ⟨(-12742639 : ℚ) / 576460752303423488, (25485279 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state14, box14⟩

end ABCFlow.Leg2Tangent.Q0
