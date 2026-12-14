/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-306480038099 : ℚ) / 576460752303423488, (612960080627 : ℚ) / 1152921504606846976⟩, ⟨(-33948195599 : ℚ) / 576460752303423488, (67896391351 : ℚ) / 1152921504606846976⟩, ⟨(-48796074123 : ℚ) / 1152921504606846976, (48796074125 : ℚ) / 1152921504606846976⟩], ![⟨(-9498570944711 : ℚ) / 1152921504606846976, (9498570944033 : ℚ) / 1152921504606846976⟩, ⟨(-286958621963 : ℚ) / 576460752303423488, (573917243925 : ℚ) / 1152921504606846976⟩, ⟨(-308804098015 : ℚ) / 1152921504606846976, (308804098013 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state128, box128⟩

end ABCFlow.Leg6Tangent.Q0
