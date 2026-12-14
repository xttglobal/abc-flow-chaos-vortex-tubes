/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-19593310635 : ℚ) / 1152921504606846976, (9796653587 : ℚ) / 576460752303423488⟩, ⟨(-12319939711 : ℚ) / 576460752303423488, (24639879407 : ℚ) / 1152921504606846976⟩, ⟨(-22502647129 : ℚ) / 1152921504606846976, (11251323563 : ℚ) / 576460752303423488⟩], ![⟨(-8060229349 : ℚ) / 36028797018963968, (128963669763 : ℚ) / 576460752303423488⟩, ⟨(-191483056665 : ℚ) / 1152921504606846976, (191483056671 : ℚ) / 1152921504606846976⟩, ⟨(-173834695601 : ℚ) / 1152921504606846976, (86917347803 : ℚ) / 576460752303423488⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state69, box69⟩

end ABCFlow.Leg7Tangent.Q1
