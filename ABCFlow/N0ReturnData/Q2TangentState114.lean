/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-571048203857 : ℚ) / 1152921504606846976, (571048202893 : ℚ) / 1152921504606846976⟩, ⟨(-653070028459 : ℚ) / 1152921504606846976, (653070028463 : ℚ) / 1152921504606846976⟩, ⟨(-207249529625 : ℚ) / 576460752303423488, (207249529623 : ℚ) / 576460752303423488⟩], ![⟨(-1958167341001 : ℚ) / 576460752303423488, (3916334682367 : ℚ) / 1152921504606846976⟩, ⟨(-1050167284381 : ℚ) / 288230376151711744, (4200669137517 : ℚ) / 1152921504606846976⟩, ⟨(-651647815379 : ℚ) / 288230376151711744, (1303295630755 : ℚ) / 576460752303423488⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state114, box114⟩

end ABCFlow.N0ReturnTangent.Q2
