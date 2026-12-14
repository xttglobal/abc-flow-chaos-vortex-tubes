/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-786081217899 : ℚ) / 1152921504606846976, (786081223925 : ℚ) / 1152921504606846976⟩, ⟨(-24957297679 : ℚ) / 288230376151711744, (99829190721 : ℚ) / 1152921504606846976⟩, ⟨(-70864912297 : ℚ) / 1152921504606846976, (17716228075 : ℚ) / 288230376151711744⟩], ![⟨(-3319891256211 : ℚ) / 576460752303423488, (3319891252405 : ℚ) / 576460752303423488⟩, ⟨(-755874860629 : ℚ) / 1152921504606846976, (755874860625 : ℚ) / 1152921504606846976⟩, ⟨(-518429638595 : ℚ) / 1152921504606846976, (518429638597 : ℚ) / 1152921504606846976⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state100, box100⟩

end ABCFlow.Leg4Tangent.Q1
