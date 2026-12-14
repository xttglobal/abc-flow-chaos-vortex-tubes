/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-35439 : ℚ) / 576460752303423488, (70877 : ℚ) / 1152921504606846976⟩, ⟨(-70687 : ℚ) / 1152921504606846976, (35345 : ℚ) / 576460752303423488⟩, ⟨(-50899 : ℚ) / 1152921504606846976, (25449 : ℚ) / 576460752303423488⟩], ![⟨(-16416395 : ℚ) / 1152921504606846976, (16416397 : ℚ) / 1152921504606846976⟩, ⟨(-1028783 : ℚ) / 72057594037927936, (8230263 : ℚ) / 576460752303423488⟩, ⟨(-11875541 : ℚ) / 1152921504606846976, (11875541 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state8, box8⟩

end ABCFlow.N0ReturnTangent.Q3
