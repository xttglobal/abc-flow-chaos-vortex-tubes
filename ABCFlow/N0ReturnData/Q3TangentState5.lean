/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-42329 : ℚ) / 1152921504606846976, (42329 : ℚ) / 1152921504606846976⟩, ⟨(-16469 : ℚ) / 576460752303423488, (32939 : ℚ) / 1152921504606846976⟩, ⟨(-17345 : ℚ) / 576460752303423488, (17345 : ℚ) / 576460752303423488⟩], ![⟨(-9617721 : ℚ) / 1152921504606846976, (9617721 : ℚ) / 1152921504606846976⟩, ⟨(-940539 : ℚ) / 144115188075855872, (940539 : ℚ) / 144115188075855872⟩, ⟨(-7931495 : ℚ) / 1152921504606846976, (7931495 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state5, box5⟩

end ABCFlow.N0ReturnTangent.Q3
