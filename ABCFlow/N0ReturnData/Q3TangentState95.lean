/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-688831967557 : ℚ) / 1152921504606846976, (688831968583 : ℚ) / 1152921504606846976⟩, ⟨(-79256469467 : ℚ) / 1152921504606846976, (79256469471 : ℚ) / 1152921504606846976⟩, ⟨(-58925679703 : ℚ) / 1152921504606846976, (58925679703 : ℚ) / 1152921504606846976⟩], ![⟨(-5550501383865 : ℚ) / 1152921504606846976, (2775250690313 : ℚ) / 576460752303423488⟩, ⟨(-300332058995 : ℚ) / 576460752303423488, (300332058993 : ℚ) / 576460752303423488⟩, ⟨(-220165379945 : ℚ) / 576460752303423488, (440330759889 : ℚ) / 1152921504606846976⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state95, box95⟩

end ABCFlow.N0ReturnTangent.Q3
