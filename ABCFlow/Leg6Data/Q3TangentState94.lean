/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-4890846923 : ℚ) / 576460752303423488, (9781693707 : ℚ) / 1152921504606846976⟩, ⟨(-12386665755 : ℚ) / 1152921504606846976, (12386665749 : ℚ) / 1152921504606846976⟩, ⟨(-354821959 : ℚ) / 1152921504606846976, (354821959 : ℚ) / 1152921504606846976⟩], ![⟨(-175648369635 : ℚ) / 1152921504606846976, (175648369661 : ℚ) / 1152921504606846976⟩, ⟨(-198061715475 : ℚ) / 1152921504606846976, (198061715457 : ℚ) / 1152921504606846976⟩, ⟨(-5690708967 : ℚ) / 1152921504606846976, (5690708969 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state94, box94⟩

end ABCFlow.Leg6Tangent.Q3
