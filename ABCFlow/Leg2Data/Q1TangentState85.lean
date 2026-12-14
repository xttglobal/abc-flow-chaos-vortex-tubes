/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-47199457543 : ℚ) / 288230376151711744, (188797829393 : ℚ) / 1152921504606846976⟩, ⟨(-64902328099 : ℚ) / 1152921504606846976, (64902328089 : ℚ) / 1152921504606846976⟩, ⟨(-52353643577 : ℚ) / 1152921504606846976, (26176821791 : ℚ) / 576460752303423488⟩], ![⟨(-1662051772327 : ℚ) / 1152921504606846976, (1662051771779 : ℚ) / 1152921504606846976⟩, ⟨(-136008436365 : ℚ) / 288230376151711744, (544033745447 : ℚ) / 1152921504606846976⟩, ⟨(-438384663959 : ℚ) / 1152921504606846976, (219192331983 : ℚ) / 576460752303423488⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state85, box85⟩

end ABCFlow.Leg2Tangent.Q1
