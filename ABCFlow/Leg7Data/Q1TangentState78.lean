/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-40732165873 : ℚ) / 576460752303423488, (5091520633 : ℚ) / 72057594037927936⟩, ⟨(-53278243301 : ℚ) / 1152921504606846976, (53278243281 : ℚ) / 1152921504606846976⟩, ⟨(-33871670053 : ℚ) / 576460752303423488, (67743340101 : ℚ) / 1152921504606846976⟩], ![⟨(-168154031459 : ℚ) / 288230376151711744, (672616126005 : ℚ) / 1152921504606846976⟩, ⟨(-204196366351 : ℚ) / 576460752303423488, (408392732707 : ℚ) / 1152921504606846976⟩, ⟨(-129242150195 : ℚ) / 288230376151711744, (32310537549 : ℚ) / 72057594037927936⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state78, box78⟩

end ABCFlow.Leg7Tangent.Q1
