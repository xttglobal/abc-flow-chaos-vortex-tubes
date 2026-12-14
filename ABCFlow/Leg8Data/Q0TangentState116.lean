/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-270998183117 : ℚ) / 288230376151711744, (33874772881 : ℚ) / 36028797018963968⟩, ⟨(-406331203029 : ℚ) / 576460752303423488, (25395700189 : ℚ) / 36028797018963968⟩, ⟨(-206141792631 : ℚ) / 576460752303423488, (412283585249 : ℚ) / 1152921504606846976⟩], ![⟨(-6712337705477 : ℚ) / 1152921504606846976, (6712337707015 : ℚ) / 1152921504606846976⟩, ⟨(-4839296134885 : ℚ) / 1152921504606846976, (302456008431 : ℚ) / 72057594037927936⟩, ⟨(-2409753053363 : ℚ) / 1152921504606846976, (1204876526685 : ℚ) / 576460752303423488⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state116, box116⟩

end ABCFlow.Leg8Tangent.Q0
