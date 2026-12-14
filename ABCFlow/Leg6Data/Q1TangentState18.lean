/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-1029427 : ℚ) / 1152921504606846976, (514713 : ℚ) / 576460752303423488⟩, ⟨(-40551 : ℚ) / 36028797018963968, (1297627 : ℚ) / 1152921504606846976⟩, ⟨(-363153 : ℚ) / 1152921504606846976, (363153 : ℚ) / 1152921504606846976⟩], ![⟨(-5730953 : ℚ) / 576460752303423488, (2865475 : ℚ) / 288230376151711744⟩, ⟨(-14251309 : ℚ) / 1152921504606846976, (14251327 : ℚ) / 1152921504606846976⟩, ⟨(-4441853 : ℚ) / 1152921504606846976, (1110463 : ℚ) / 288230376151711744⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state18, box18⟩

end ABCFlow.Leg6Tangent.Q1
