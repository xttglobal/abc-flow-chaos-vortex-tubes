/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-582851617229 : ℚ) / 288230376151711744, (2331406469201 : ℚ) / 1152921504606846976⟩, ⟨(-1040716543657 : ℚ) / 1152921504606846976, (130089567957 : ℚ) / 144115188075855872⟩, ⟨(-91015402575 : ℚ) / 288230376151711744, (182030805147 : ℚ) / 576460752303423488⟩], ![⟨(-3805661538425 : ℚ) / 288230376151711744, (15222646152821 : ℚ) / 1152921504606846976⟩, ⟨(-3327319552353 : ℚ) / 576460752303423488, (3327319552349 : ℚ) / 576460752303423488⟩, ⟨(-2290681736975 : ℚ) / 1152921504606846976, (1145340868485 : ℚ) / 576460752303423488⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state120, box120⟩

end ABCFlow.N0ReturnTangent.Q3
