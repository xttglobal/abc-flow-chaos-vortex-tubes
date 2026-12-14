/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-953601 : ℚ) / 288230376151711744, (3814385 : ℚ) / 1152921504606846976⟩, ⟨(-2705077 : ℚ) / 1152921504606846976, (2705059 : ℚ) / 1152921504606846976⟩, ⟨(-314189 : ℚ) / 576460752303423488, (314189 : ℚ) / 576460752303423488⟩], ![⟨(-392994163 : ℚ) / 576460752303423488, (392994167 : ℚ) / 576460752303423488⟩, ⟨(-268234993 : ℚ) / 576460752303423488, (134117497 : ℚ) / 288230376151711744⟩, ⟨(-24359991 : ℚ) / 288230376151711744, (97439965 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state29, box29⟩

end ABCFlow.N0ReturnTangent.Q2
