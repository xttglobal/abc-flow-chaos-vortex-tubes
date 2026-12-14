/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-515808153885 : ℚ) / 1152921504606846976, (515808158043 : ℚ) / 1152921504606846976⟩, ⟨(-40923700641 : ℚ) / 576460752303423488, (81847401287 : ℚ) / 1152921504606846976⟩, ⟨(-48943933599 : ℚ) / 1152921504606846976, (48943933601 : ℚ) / 1152921504606846976⟩], ![⟨(-4403208882037 : ℚ) / 1152921504606846976, (2201604438391 : ℚ) / 576460752303423488⟩, ⟨(-664086497371 : ℚ) / 1152921504606846976, (332043248683 : ℚ) / 576460752303423488⟩, ⟨(-395201560591 : ℚ) / 1152921504606846976, (395201560593 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state93, box93⟩

end ABCFlow.Leg4Tangent.Q1
