/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-2079618617 : ℚ) / 1152921504606846976, (2079615737 : ℚ) / 1152921504606846976⟩, ⟨(-747182621 : ℚ) / 1152921504606846976, (747182603 : ℚ) / 1152921504606846976⟩, ⟨(-610328599 : ℚ) / 1152921504606846976, (610328597 : ℚ) / 1152921504606846976⟩], ![⟨(-26254953619 : ℚ) / 288230376151711744, (26254953693 : ℚ) / 288230376151711744⟩, ⟨(-2201033049 : ℚ) / 288230376151711744, (4402066099 : ℚ) / 576460752303423488⟩, ⟨(-3288473727 : ℚ) / 576460752303423488, (6576947453 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state56, box56⟩

end ABCFlow.Leg7Tangent.Q1
