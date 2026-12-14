/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-5733599 : ℚ) / 1152921504606846976, (2866799 : ℚ) / 576460752303423488⟩, ⟨(-932451 : ℚ) / 288230376151711744, (3729825 : ℚ) / 1152921504606846976⟩, ⟨(-248061 : ℚ) / 288230376151711744, (992245 : ℚ) / 1152921504606846976⟩], ![⟨(-8716925 : ℚ) / 9007199254740992, (1115766379 : ℚ) / 1152921504606846976⟩, ⟨(-676041609 : ℚ) / 1152921504606846976, (338020797 : ℚ) / 576460752303423488⟩, ⟨(-131420013 : ℚ) / 1152921504606846976, (32855003 : ℚ) / 288230376151711744⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state31, box31⟩

end ABCFlow.N0ReturnTangent.Q3
