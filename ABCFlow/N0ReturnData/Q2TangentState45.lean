/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-35795517 : ℚ) / 288230376151711744, (35795447 : ℚ) / 288230376151711744⟩, ⟨(-29762629 : ℚ) / 1152921504606846976, (14881307 : ℚ) / 576460752303423488⟩, ⟨(-22668087 : ℚ) / 1152921504606846976, (22668085 : ℚ) / 1152921504606846976⟩], ![⟨(-7692075153 : ℚ) / 576460752303423488, (7692075205 : ℚ) / 576460752303423488⟩, ⟨(-693895803 : ℚ) / 576460752303423488, (1387791609 : ℚ) / 1152921504606846976⟩, ⟨(-635968743 : ℚ) / 1152921504606846976, (635968743 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state45, box45⟩

end ABCFlow.N0ReturnTangent.Q2
