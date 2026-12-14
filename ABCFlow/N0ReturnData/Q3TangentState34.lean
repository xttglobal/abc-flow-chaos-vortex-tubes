/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-12141381 : ℚ) / 1152921504606846976, (12141387 : ℚ) / 1152921504606846976⟩, ⟨(-5786445 : ℚ) / 1152921504606846976, (1446617 : ℚ) / 288230376151711744⟩, ⟨(-973681 : ℚ) / 576460752303423488, (973681 : ℚ) / 576460752303423488⟩], ![⟨(-2121158443 : ℚ) / 1152921504606846976, (1060579203 : ℚ) / 576460752303423488⟩, ⟨(-437315647 : ℚ) / 576460752303423488, (218657819 : ℚ) / 288230376151711744⟩, ⟨(-196169355 : ℚ) / 1152921504606846976, (98084677 : ℚ) / 576460752303423488⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state34, box34⟩

end ABCFlow.N0ReturnTangent.Q3
