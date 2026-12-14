/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State25
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-22017975 : ℚ) / 1152921504606846976, (11008985 : ℚ) / 576460752303423488⟩, ⟨(-17530591 : ℚ) / 1152921504606846976, (8765291 : ℚ) / 576460752303423488⟩, ⟨(-865397 : ℚ) / 288230376151711744, (865397 : ℚ) / 288230376151711744⟩], ![⟨(-2842530827 : ℚ) / 576460752303423488, (5685061637 : ℚ) / 1152921504606846976⟩, ⟨(-2253436561 : ℚ) / 576460752303423488, (2253436559 : ℚ) / 576460752303423488⟩, ⟨(-791949223 : ℚ) / 1152921504606846976, (395974611 : ℚ) / 576460752303423488⟩]]

def state25 : QuadraticTangentState := ⟨M0QuadraticTrace.state25, box25⟩

end ABCFlow.M0QuadraticTangentTrace
