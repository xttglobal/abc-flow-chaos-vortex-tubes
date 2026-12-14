/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-395211 : ℚ) / 288230376151711744, (1580841 : ℚ) / 1152921504606846976⟩, ⟨(-1248569 : ℚ) / 1152921504606846976, (1248571 : ℚ) / 1152921504606846976⟩, ⟨(-241411 : ℚ) / 1152921504606846976, (241409 : ℚ) / 1152921504606846976⟩], ![⟨(-188841149 : ℚ) / 576460752303423488, (188841145 : ℚ) / 576460752303423488⟩, ⟨(-74268849 : ℚ) / 288230376151711744, (74268847 : ℚ) / 288230376151711744⟩, ⟨(-3199757 : ℚ) / 72057594037927936, (3199757 : ℚ) / 72057594037927936⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state25, box25⟩

end ABCFlow.Leg2Tangent.Q3
