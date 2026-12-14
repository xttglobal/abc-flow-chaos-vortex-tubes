/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-162909 : ℚ) / 1152921504606846976, (162911 : ℚ) / 1152921504606846976⟩, ⟨(-32199 : ℚ) / 288230376151711744, (32199 : ℚ) / 288230376151711744⟩, ⟨(-92853 : ℚ) / 1152921504606846976, (92857 : ℚ) / 1152921504606846976⟩], ![⟨(-19072285 : ℚ) / 576460752303423488, (38144573 : ℚ) / 1152921504606846976⟩, ⟨(-30277445 : ℚ) / 1152921504606846976, (30277445 : ℚ) / 1152921504606846976⟩, ⟨(-10948369 : ℚ) / 576460752303423488, (10948369 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state11, box11⟩

end ABCFlow.N0ReturnTangent.Q1
