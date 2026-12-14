/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-33029 : ℚ) / 1152921504606846976, (33029 : ℚ) / 1152921504606846976⟩, ⟨(-27483 : ℚ) / 1152921504606846976, (27483 : ℚ) / 1152921504606846976⟩, ⟨(-26467 : ℚ) / 1152921504606846976, (26467 : ℚ) / 1152921504606846976⟩], ![⟨(-464841 : ℚ) / 72057594037927936, (3718729 : ℚ) / 576460752303423488⟩, ⟨(-6217293 : ℚ) / 1152921504606846976, (3108647 : ℚ) / 576460752303423488⟩, ⟨(-2995493 : ℚ) / 576460752303423488, (2995493 : ℚ) / 576460752303423488⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state4, box4⟩

end ABCFlow.N0ReturnTangent.Q3
