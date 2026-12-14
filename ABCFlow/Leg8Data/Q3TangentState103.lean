/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-624523156237 : ℚ) / 1152921504606846976, (312261578419 : ℚ) / 576460752303423488⟩, ⟨(-241466547777 : ℚ) / 1152921504606846976, (241466547791 : ℚ) / 1152921504606846976⟩, ⟨(-51338608955 : ℚ) / 576460752303423488, (102677217903 : ℚ) / 1152921504606846976⟩], ![⟨(-4578978511549 : ℚ) / 1152921504606846976, (4578978512533 : ℚ) / 1152921504606846976⟩, ⟨(-1533431340875 : ℚ) / 1152921504606846976, (1533431340869 : ℚ) / 1152921504606846976⟩, ⟨(-615198358349 : ℚ) / 1152921504606846976, (307599179177 : ℚ) / 576460752303423488⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state103, box103⟩

end ABCFlow.Leg8Tangent.Q3
