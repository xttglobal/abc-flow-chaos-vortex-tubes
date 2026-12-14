/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-228049 : ℚ) / 576460752303423488, (228047 : ℚ) / 576460752303423488⟩, ⟨(-344551 : ℚ) / 1152921504606846976, (172273 : ℚ) / 576460752303423488⟩, ⟨(-52893 : ℚ) / 576460752303423488, (52893 : ℚ) / 576460752303423488⟩], ![⟨(-53367015 : ℚ) / 576460752303423488, (106734029 : ℚ) / 1152921504606846976⟩, ⟨(-20174147 : ℚ) / 288230376151711744, (40348295 : ℚ) / 576460752303423488⟩, ⟨(-24547175 : ℚ) / 1152921504606846976, (24547177 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state17, box17⟩

end ABCFlow.N0ReturnTangent.Q2
