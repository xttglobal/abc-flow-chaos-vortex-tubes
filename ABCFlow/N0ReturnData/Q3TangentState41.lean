/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-30029153 : ℚ) / 576460752303423488, (15014585 : ℚ) / 288230376151711744⟩, ⟨(-119509 : ℚ) / 9007199254740992, (7648585 : ℚ) / 576460752303423488⟩, ⟨(-9007089 : ℚ) / 1152921504606846976, (9007089 : ℚ) / 1152921504606846976⟩], ![⟨(-7771654545 : ℚ) / 1152921504606846976, (7771654427 : ℚ) / 1152921504606846976⟩, ⟨(-603651077 : ℚ) / 576460752303423488, (1207302139 : ℚ) / 1152921504606846976⟩, ⟨(-416830861 : ℚ) / 1152921504606846976, (416830861 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state41, box41⟩

end ABCFlow.N0ReturnTangent.Q3
