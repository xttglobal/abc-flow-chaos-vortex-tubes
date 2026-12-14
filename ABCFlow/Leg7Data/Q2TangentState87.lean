/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-5474907153 : ℚ) / 18014398509481984, (175197030055 : ℚ) / 576460752303423488⟩, ⟨(-6847555959 : ℚ) / 72057594037927936, (109560895349 : ℚ) / 1152921504606846976⟩, ⟨(-39005657779 : ℚ) / 576460752303423488, (78011315557 : ℚ) / 1152921504606846976⟩], ![⟨(-1394883131389 : ℚ) / 576460752303423488, (2789766265231 : ℚ) / 1152921504606846976⟩, ⟨(-209157183257 : ℚ) / 288230376151711744, (836628733007 : ℚ) / 1152921504606846976⟩, ⟨(-595144162105 : ℚ) / 1152921504606846976, (37196510133 : ℚ) / 72057594037927936⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state87, box87⟩

end ABCFlow.Leg7Tangent.Q2
