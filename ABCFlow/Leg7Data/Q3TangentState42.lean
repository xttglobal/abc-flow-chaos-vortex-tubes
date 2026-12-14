/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-79156051 : ℚ) / 1152921504606846976, (79156011 : ℚ) / 1152921504606846976⟩, ⟨(-10353465 : ℚ) / 576460752303423488, (5176731 : ℚ) / 288230376151711744⟩, ⟨(-12271545 : ℚ) / 1152921504606846976, (12271545 : ℚ) / 1152921504606846976⟩], ![⟨(-4845208793 : ℚ) / 576460752303423488, (9690417731 : ℚ) / 1152921504606846976⟩, ⟨(-1554570113 : ℚ) / 1152921504606846976, (777285063 : ℚ) / 576460752303423488⟩, ⟨(-555507425 : ℚ) / 1152921504606846976, (138876857 : ℚ) / 288230376151711744⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state42, box42⟩

end ABCFlow.Leg7Tangent.Q3
