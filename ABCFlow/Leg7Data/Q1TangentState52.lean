/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-751136723 : ℚ) / 1152921504606846976, (375567573 : ℚ) / 576460752303423488⟩, ⟨(-93874109 : ℚ) / 576460752303423488, (46937049 : ℚ) / 288230376151711744⟩, ⟨(-164817303 : ℚ) / 1152921504606846976, (164817303 : ℚ) / 1152921504606846976⟩], ![⟨(-53478233053 : ℚ) / 1152921504606846976, (53478233215 : ℚ) / 1152921504606846976⟩, ⟨(-3405558259 : ℚ) / 1152921504606846976, (3405558261 : ℚ) / 1152921504606846976⟩, ⟨(-289119847 : ℚ) / 144115188075855872, (289119847 : ℚ) / 144115188075855872⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state52, box52⟩

end ABCFlow.Leg7Tangent.Q1
