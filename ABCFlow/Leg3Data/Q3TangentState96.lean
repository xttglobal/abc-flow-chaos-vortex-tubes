/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-291601967387 : ℚ) / 576460752303423488, (291601968189 : ℚ) / 576460752303423488⟩, ⟨(-16731795359 : ℚ) / 288230376151711744, (66927181447 : ℚ) / 1152921504606846976⟩, ⟨(-50016794345 : ℚ) / 1152921504606846976, (12504198583 : ℚ) / 288230376151711744⟩], ![⟨(-5437296893395 : ℚ) / 1152921504606846976, (5437296889269 : ℚ) / 1152921504606846976⟩, ⟨(-580013250221 : ℚ) / 1152921504606846976, (580013250235 : ℚ) / 1152921504606846976⟩, ⟨(-213083046347 : ℚ) / 576460752303423488, (106541523169 : ℚ) / 288230376151711744⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state96, box96⟩

end ABCFlow.Leg3Tangent.Q3
