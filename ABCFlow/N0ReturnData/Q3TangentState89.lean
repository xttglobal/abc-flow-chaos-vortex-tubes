/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-373081615965 : ℚ) / 1152921504606846976, (186540808275 : ℚ) / 576460752303423488⟩, ⟨(-38962947759 : ℚ) / 576460752303423488, (19481473881 : ℚ) / 288230376151711744⟩, ⟨(-46961659077 : ℚ) / 1152921504606846976, (23480829539 : ℚ) / 576460752303423488⟩], ![⟨(-3021288018837 : ℚ) / 1152921504606846976, (3021288016989 : ℚ) / 1152921504606846976⟩, ⟨(-603670727857 : ℚ) / 1152921504606846976, (603670727849 : ℚ) / 1152921504606846976⟩, ⟨(-181539614805 : ℚ) / 576460752303423488, (181539614805 : ℚ) / 576460752303423488⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state89, box89⟩

end ABCFlow.N0ReturnTangent.Q3
