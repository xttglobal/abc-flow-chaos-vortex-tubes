/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-3107 : ℚ) / 72057594037927936, (49711 : ℚ) / 1152921504606846976⟩, ⟨(-39021 : ℚ) / 1152921504606846976, (39019 : ℚ) / 1152921504606846976⟩, ⟨(-42013 : ℚ) / 1152921504606846976, (42013 : ℚ) / 1152921504606846976⟩], ![⟨(-5690175 : ℚ) / 576460752303423488, (88909 : ℚ) / 9007199254740992⟩, ⟨(-4491647 : ℚ) / 576460752303423488, (8983295 : ℚ) / 1152921504606846976⟩, ⟨(-9685133 : ℚ) / 1152921504606846976, (2421283 : ℚ) / 288230376151711744⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state6, box6⟩

end ABCFlow.N0ReturnTangent.Q2
