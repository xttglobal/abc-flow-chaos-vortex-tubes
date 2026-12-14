/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-585090312271 : ℚ) / 1152921504606846976, (585090309071 : ℚ) / 1152921504606846976⟩, ⟨(-182879884847 : ℚ) / 1152921504606846976, (182879884853 : ℚ) / 1152921504606846976⟩, ⟨(-19071654783 : ℚ) / 288230376151711744, (76286619131 : ℚ) / 1152921504606846976⟩], ![⟨(-2307595321015 : ℚ) / 576460752303423488, (1153797660807 : ℚ) / 288230376151711744⟩, ⟨(-626196093465 : ℚ) / 576460752303423488, (1252392186927 : ℚ) / 1152921504606846976⟩, ⟨(-246586128023 : ℚ) / 576460752303423488, (493172256045 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state102, box102⟩

end ABCFlow.N0ReturnTangent.Q2
