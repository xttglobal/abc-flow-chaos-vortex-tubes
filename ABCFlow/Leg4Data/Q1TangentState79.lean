/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-64735579463 : ℚ) / 1152921504606846976, (32367790223 : ℚ) / 576460752303423488⟩, ⟨(-18495387247 : ℚ) / 576460752303423488, (36990774507 : ℚ) / 1152921504606846976⟩, ⟨(-53305156723 : ℚ) / 1152921504606846976, (53305156721 : ℚ) / 1152921504606846976⟩], ![⟨(-575365067625 : ℚ) / 1152921504606846976, (287682533189 : ℚ) / 576460752303423488⟩, ⟨(-303190649403 : ℚ) / 1152921504606846976, (303190649395 : ℚ) / 1152921504606846976⟩, ⟨(-217540828645 : ℚ) / 576460752303423488, (217540828647 : ℚ) / 576460752303423488⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state79, box79⟩

end ABCFlow.Leg4Tangent.Q1
