/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-70381 : ℚ) / 576460752303423488, (4399 : ℚ) / 36028797018963968⟩, ⟨(-55647 : ℚ) / 576460752303423488, (27823 : ℚ) / 288230376151711744⟩, ⟨(-80239 : ℚ) / 1152921504606846976, (80241 : ℚ) / 1152921504606846976⟩], ![⟨(-19032801 : ℚ) / 576460752303423488, (9516401 : ℚ) / 288230376151711744⟩, ⟨(-30215557 : ℚ) / 1152921504606846976, (30215559 : ℚ) / 1152921504606846976⟩, ⟨(-10925913 : ℚ) / 576460752303423488, (21851829 : ℚ) / 1152921504606846976⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state11, box11⟩

end ABCFlow.Leg3Tangent.Q1
