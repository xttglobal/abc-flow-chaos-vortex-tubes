/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-337321019229 : ℚ) / 576460752303423488, (337321021273 : ℚ) / 576460752303423488⟩, ⟨(-113319800987 : ℚ) / 1152921504606846976, (113319800989 : ℚ) / 1152921504606846976⟩, ⟨(-16003562595 : ℚ) / 288230376151711744, (32007125191 : ℚ) / 576460752303423488⟩], ![⟨(-1337266435649 : ℚ) / 288230376151711744, (2674532873469 : ℚ) / 576460752303423488⟩, ⟨(-430810541153 : ℚ) / 576460752303423488, (861621082283 : ℚ) / 1152921504606846976⟩, ⟨(-484550945947 : ℚ) / 1152921504606846976, (484550945963 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state92, box92⟩

end ABCFlow.Leg7Tangent.Q2
