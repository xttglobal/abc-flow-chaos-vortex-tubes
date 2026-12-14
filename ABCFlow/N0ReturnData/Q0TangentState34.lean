/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-6071697 : ℚ) / 576460752303423488, (12143393 : ℚ) / 1152921504606846976⟩, ⟨(-5771895 : ℚ) / 1152921504606846976, (1442973 : ℚ) / 288230376151711744⟩, ⟨(-1944565 : ℚ) / 1152921504606846976, (486141 : ℚ) / 288230376151711744⟩], ![⟨(-2120821665 : ℚ) / 1152921504606846976, (1060410837 : ℚ) / 576460752303423488⟩, ⟨(-435827505 : ℚ) / 576460752303423488, (871655015 : ℚ) / 1152921504606846976⟩, ⟨(-195517879 : ℚ) / 1152921504606846976, (97758939 : ℚ) / 576460752303423488⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state34, box34⟩

end ABCFlow.N0ReturnTangent.Q0
