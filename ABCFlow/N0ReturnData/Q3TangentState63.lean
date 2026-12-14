/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-4757441999 : ℚ) / 576460752303423488, (9514884559 : ℚ) / 1152921504606846976⟩, ⟨(-6890845345 : ℚ) / 1152921504606846976, (3445422675 : ℚ) / 576460752303423488⟩, ⟨(-7241662485 : ℚ) / 1152921504606846976, (7241662485 : ℚ) / 1152921504606846976⟩], ![⟨(-203430319311 : ℚ) / 1152921504606846976, (203430317473 : ℚ) / 1152921504606846976⟩, ⟨(-3644015923 : ℚ) / 72057594037927936, (58304254757 : ℚ) / 1152921504606846976⟩, ⟨(-15170460479 : ℚ) / 288230376151711744, (15170460479 : ℚ) / 288230376151711744⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state63, box63⟩

end ABCFlow.N0ReturnTangent.Q3
