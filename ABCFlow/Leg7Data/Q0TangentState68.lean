/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-18582286597 : ℚ) / 1152921504606846976, (18582284289 : ℚ) / 1152921504606846976⟩, ⟨(-21126142947 : ℚ) / 1152921504606846976, (21126142931 : ℚ) / 1152921504606846976⟩, ⟨(-19031645617 : ℚ) / 1152921504606846976, (1189477851 : ℚ) / 72057594037927936⟩], ![⟨(-263115844939 : ℚ) / 1152921504606846976, (131557922515 : ℚ) / 576460752303423488⟩, ⟨(-164934805473 : ℚ) / 1152921504606846976, (82467402739 : ℚ) / 576460752303423488⟩, ⟨(-73882777031 : ℚ) / 576460752303423488, (9235347129 : ℚ) / 72057594037927936⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state68, box68⟩

end ABCFlow.Leg7Tangent.Q0
