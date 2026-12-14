/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-4547756705439 : ℚ) / 1152921504606846976, (2273878353391 : ℚ) / 576460752303423488⟩, ⟨(-589457709363 : ℚ) / 1152921504606846976, (589457709385 : ℚ) / 1152921504606846976⟩, ⟨(-40108006155 : ℚ) / 288230376151711744, (160432024629 : ℚ) / 1152921504606846976⟩], ![⟨(-34098314046931 : ℚ) / 1152921504606846976, (17049157024239 : ℚ) / 576460752303423488⟩, ⟨(-4329746576365 : ℚ) / 1152921504606846976, (2164873288185 : ℚ) / 576460752303423488⟩, ⟨(-1159081287237 : ℚ) / 1152921504606846976, (1159081287241 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state127, box127⟩

end ABCFlow.Leg3Tangent.Q1
