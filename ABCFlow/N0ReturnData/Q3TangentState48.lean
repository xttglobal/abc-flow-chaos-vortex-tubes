/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-278064219 : ℚ) / 1152921504606846976, (278064325 : ℚ) / 1152921504606846976⟩, ⟨(-29365439 : ℚ) / 576460752303423488, (58730891 : ℚ) / 1152921504606846976⟩, ⟨(-49208767 : ℚ) / 1152921504606846976, (49208763 : ℚ) / 1152921504606846976⟩], ![⟨(-25577459331 : ℚ) / 1152921504606846976, (12788729487 : ℚ) / 576460752303423488⟩, ⟨(-1733727523 : ℚ) / 1152921504606846976, (1733727513 : ℚ) / 1152921504606846976⟩, ⟨(-957237947 : ℚ) / 1152921504606846976, (957237949 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state48, box48⟩

end ABCFlow.N0ReturnTangent.Q3
