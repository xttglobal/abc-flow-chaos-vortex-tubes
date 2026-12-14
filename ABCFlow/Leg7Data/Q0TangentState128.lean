/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-8228302960345 : ℚ) / 1152921504606846976, (4114151478729 : ℚ) / 576460752303423488⟩, ⟨(-1062324490979 : ℚ) / 1152921504606846976, (1062324490945 : ℚ) / 1152921504606846976⟩, ⟨(-322750324559 : ℚ) / 1152921504606846976, (161375162273 : ℚ) / 576460752303423488⟩], ![⟨(-26192574738181 : ℚ) / 576460752303423488, (26192574738157 : ℚ) / 576460752303423488⟩, ⟨(-6632137860597 : ℚ) / 1152921504606846976, (6632137860633 : ℚ) / 1152921504606846976⟩, ⟨(-1983538062353 : ℚ) / 1152921504606846976, (991769031187 : ℚ) / 576460752303423488⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state128, box128⟩

end ABCFlow.Leg7Tangent.Q0
