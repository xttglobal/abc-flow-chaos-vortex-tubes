/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-306441 : ℚ) / 1152921504606846976, (306443 : ℚ) / 1152921504606846976⟩, ⟨(-106813 : ℚ) / 576460752303423488, (53407 : ℚ) / 288230376151711744⟩, ⟨(-108077 : ℚ) / 1152921504606846976, (54041 : ℚ) / 576460752303423488⟩], ![⟨(-71981497 : ℚ) / 1152921504606846976, (17995375 : ℚ) / 288230376151711744⟩, ⟨(-786151 : ℚ) / 18014398509481984, (50313665 : ℚ) / 1152921504606846976⟩, ⟨(-25509543 : ℚ) / 1152921504606846976, (25509543 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state14, box14⟩

end ABCFlow.N0ReturnTangent.Q1
